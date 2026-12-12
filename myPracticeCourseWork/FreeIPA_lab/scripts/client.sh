#!/usr/bin/env bash

set -Eeuo pipefail

###############################################################################
# FreeIPA PoC client provisioning
#
# Arguments supplied by the Vagrantfile:
#   $1 = IPA DNS domain
#   $2 = Kerberos realm
#   $3 = IPA server IPv4 address
#   $4 = IPA administrator password
###############################################################################

DOMAIN="${1:?Missing IPA domain}"
REALM="${2:?Missing Kerberos realm}"
SERVER_IP="${3:?Missing FreeIPA server IP address}"
ADMIN_PASSWORD="${4:?Missing IPA administrator password}"

SERVER="ipa.${DOMAIN}"
FQDN="client.${DOMAIN}"
TEST_USER="alice"

LOG_FILE="/var/log/freeipa-poc-client-provision.log"

###############################################################################
# Logging and error handling
###############################################################################

exec > >(tee -a "${LOG_FILE}") 2>&1

on_error() {
    local exit_code=$?
    local line_number="${1:-unknown}"

    echo
    echo "ERROR: FreeIPA client provisioning failed."
    echo "Line: ${line_number}"
    echo "Exit code: ${exit_code}"
    echo "Log: ${LOG_FILE}"
    echo

    systemctl status sssd --no-pager -l 2>/dev/null || true
    journalctl -u sssd -n 30 --no-pager 2>/dev/null || true

    exit "${exit_code}"
}

trap 'on_error ${LINENO}' ERR

echo "============================================================"
echo "Starting FreeIPA PoC client provisioning"
echo "Client:     ${FQDN}"
echo "IPA server: ${SERVER}"
echo "Domain:     ${DOMAIN}"
echo "Realm:      ${REALM}"
echo "============================================================"

###############################################################################
# Basic validation
###############################################################################

if [[ "${EUID}" -ne 0 ]]; then
    echo "This script must run as root."
    exit 1
fi

if [[ ! "${SERVER_IP}" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Invalid FreeIPA server IPv4 address: ${SERVER_IP}"
    exit 1
fi

###############################################################################
# Detect the client's private IPv4 address
###############################################################################

CLIENT_IP=""

# Prefer the Vagrant host-only address in the 192.168.56.0/24 network.
CLIENT_IP="$(
    ip -4 -o addr show scope global |
        awk '$4 ~ /^192\.168\.56\./ {
            split($4, address, "/")
            print address[1]
            exit
        }'
)"

# Fall back to the source address used to reach the FreeIPA server.
if [[ -z "${CLIENT_IP}" ]]; then
    CLIENT_IP="$(
        ip route get "${SERVER_IP}" |
            awk '{
                for (field = 1; field <= NF; field++) {
                    if ($field == "src") {
                        print $(field + 1)
                        exit
                    }
                }
            }'
    )"
fi

if [[ -z "${CLIENT_IP}" ]]; then
    echo "Unable to determine the client's private IPv4 address."
    ip -4 address show
    exit 1
fi

echo "Detected client address: ${CLIENT_IP}"

###############################################################################
# Configure hostname and local name resolution
###############################################################################

hostnamectl set-hostname "${FQDN}"

# Remove old entries for the IPA server and client to keep reruns clean.
sed -i "\|[[:space:]]${SERVER}\([[:space:]]\|$\)|d" /etc/hosts
sed -i "\|[[:space:]]${FQDN}\([[:space:]]\|$\)|d" /etc/hosts

cat >> /etc/hosts <<EOF
${SERVER_IP} ${SERVER} ipa
${CLIENT_IP} ${FQDN} client
EOF

echo "Configured hostname and /etc/hosts."

###############################################################################
# Install packages before starting their services
###############################################################################

echo "Installing FreeIPA client packages..."

dnf -y install \
    chrony \
    curl \
    ipa-client \
    oddjob \
    oddjob-mkhomedir \
    openssh-clients \
    openssh-server \
    sssd-tools \
    sudo

systemctl enable --now chronyd
systemctl enable --now sshd
systemctl enable --now oddjobd

echo "Required packages and base services are ready."

###############################################################################
# Enable password-based SSH authentication for the isolated PoC
###############################################################################

# Rocky Linux cloud/Vagrant images can disable password authentication.
# The PoC needs password authentication to demonstrate an IPA user login.
mkdir -p /etc/ssh/sshd_config.d

cat > /etc/ssh/sshd_config.d/60-freeipa-poc.conf <<EOF
PasswordAuthentication yes
KbdInteractiveAuthentication yes
UsePAM yes
EOF

sshd -t
systemctl restart sshd

echo "SSH password authentication enabled for the isolated PoC."

###############################################################################
# Verify name resolution and network reachability
###############################################################################

echo "Checking FreeIPA server name resolution..."

RESOLVED_SERVER_IP="$(
    getent ahostsv4 "${SERVER}" |
        awk 'NR == 1 { print $1 }'
)"

if [[ -z "${RESOLVED_SERVER_IP}" ]]; then
    echo "Unable to resolve ${SERVER}."
    exit 1
fi

if [[ "${RESOLVED_SERVER_IP}" != "${SERVER_IP}" ]]; then
    echo "Warning: ${SERVER} resolved to ${RESOLVED_SERVER_IP},"
    echo "but ${SERVER_IP} was expected."
fi

echo "${SERVER} resolves to ${RESOLVED_SERVER_IP}."

if ! ping -c 2 -W 3 "${SERVER_IP}" > /dev/null; then
    echo "The FreeIPA server ${SERVER_IP} is not reachable by ICMP."
    exit 1
fi

###############################################################################
# Wait for FreeIPA to become ready
###############################################################################

echo "Waiting for the FreeIPA HTTPS service..."

IPA_READY=false

for attempt in $(seq 1 60); do
    if curl \
        --silent \
        --insecure \
        --fail \
        --connect-timeout 5 \
        "https://${SERVER}/ipa/ui/" \
        > /dev/null; then

        IPA_READY=true
        echo "FreeIPA HTTPS service is responding."
        break
    fi

    echo "Waiting for ${SERVER}, attempt ${attempt}/60..."
    sleep 10
done

if [[ "${IPA_READY}" != "true" ]]; then
    echo "The FreeIPA server did not become ready within 10 minutes."
    echo "Check the server with: sudo ipactl status"
    exit 1
fi

###############################################################################
# Check the required FreeIPA ports
###############################################################################

echo "Testing important FreeIPA ports..."

for PORT in 53 80 88 389 443; do
    if timeout 5 bash -c \
        "true > /dev/tcp/${SERVER_IP}/${PORT}" 2>/dev/null; then

        echo "TCP port ${PORT}: reachable"
    else
        echo "TCP port ${PORT}: not reachable"
        exit 1
    fi
done

###############################################################################
# Enrol the client
###############################################################################

if [[ -f /etc/ipa/default.conf ]]; then
    echo "The client already has FreeIPA configuration."
    echo "Skipping ipa-client-install."
else
    echo "Enrolling ${FQDN} with ${SERVER}..."

    ipa-client-install \
        --unattended \
        --hostname="${FQDN}" \
        --domain="${DOMAIN}" \
        --realm="${REALM}" \
        --server="${SERVER}" \
        --principal="admin" \
        --password="${ADMIN_PASSWORD}" \
        --mkhomedir \
        --force-join \
        --no-ntp

    echo "ipa-client-install completed."
fi

###############################################################################
# Start and validate client services
###############################################################################

systemctl enable sssd
systemctl restart sssd
systemctl restart oddjobd

if ! systemctl is-active --quiet sssd; then
    echo "SSSD is not running."
    systemctl status sssd --no-pager -l || true
    exit 1
fi

echo "SSSD is running."

###############################################################################
# Clear stale caches and wait for central identity resolution
###############################################################################

sss_cache -E || true

echo "Waiting for the central account ${TEST_USER}..."

USER_READY=false

for attempt in $(seq 1 30); do
    if getent passwd "${TEST_USER}" > /dev/null; then
        USER_READY=true
        break
    fi

    echo "Waiting for SSSD identity lookup, attempt ${attempt}/30..."
    sleep 5
done

if [[ "${USER_READY}" != "true" ]]; then
    echo "The central account ${TEST_USER} could not be resolved."
    echo
    echo "SSSD status:"
    systemctl status sssd --no-pager -l || true
    echo
    echo "Recent SSSD messages:"
    journalctl -u sssd -n 50 --no-pager || true
    exit 1
fi

###############################################################################
# Validate Kerberos discovery
###############################################################################

echo "Checking Kerberos configuration..."

if [[ ! -f /etc/krb5.conf ]]; then
    echo "/etc/krb5.conf was not created."
    exit 1
fi

if ! grep -qi "${REALM}" /etc/krb5.conf; then
    echo "The Kerberos realm ${REALM} is absent from /etc/krb5.conf."
    exit 1
fi

###############################################################################
# Create validation instructions
###############################################################################

cat > /root/POC-CLIENT-VALIDATION.txt <<EOF
FreeIPA PoC client validation

Client hostname: ${FQDN}
FreeIPA server: ${SERVER}
FreeIPA domain: ${DOMAIN}
Kerberos realm: ${REALM}

Central test user: ${TEST_USER}
Initial test password: AlicePass123!

Validation commands:

1. Resolve the central user:
   getent passwd ${TEST_USER}

2. Display identity and group membership:
   id ${TEST_USER}

3. Test an actual central login:
   ssh ${TEST_USER}@localhost

4. As ${TEST_USER}, check central sudo policy:
   sudo -l

5. Test privilege elevation:
   sudo whoami

Expected sudo result:
   root
EOF

chmod 600 /root/POC-CLIENT-VALIDATION.txt

###############################################################################
# Final validation
###############################################################################

echo
echo "Central user record:"
getent passwd "${TEST_USER}"

echo
echo "Central identity and group membership:"
id "${TEST_USER}"

echo
echo "SSSD service status:"
systemctl is-active sssd

echo
echo "IPA client configuration:"
grep -E '^(host|basedn|realm|domain|server)' \
    /etc/ipa/default.conf || true

echo
echo "============================================================"
echo "FreeIPA client provisioning completed successfully."
echo "Client:     ${FQDN}"
echo "IPA server: ${SERVER}"
echo "Test user:  ${TEST_USER}"
echo "Validation: /root/POC-CLIENT-VALIDATION.txt"
echo "Log:        ${LOG_FILE}"
echo "============================================================"