#!/usr/bin/env bash

set -Eeuo pipefail

###############################################################################
# FreeIPA PoC server provisioning
#
# Arguments supplied by the Vagrantfile:
#   $1 = IPA DNS domain
#   $2 = Kerberos realm
#   $3 = IPA server IPv4 address
#   $4 = IPA administrator password
#   $5 = Directory Manager password
###############################################################################

DOMAIN="${1:?Missing IPA domain}"
REALM="${2:?Missing Kerberos realm}"
SERVER_IP="${3:?Missing server IP address}"
ADMIN_PASSWORD="${4:?Missing IPA administrator password}"
DS_PASSWORD="${5:?Missing Directory Manager password}"

FQDN="ipa.${DOMAIN}"
TEST_USER="alice"
TEST_USER_PASSWORD="AlicePass123!"
ADMIN_GROUP="linux-admins"
SUDO_RULE="linux-admin-sudo"

LOG_FILE="/var/log/freeipa-poc-provision.log"

###############################################################################
# Logging and error handling
###############################################################################

exec > >(tee -a "${LOG_FILE}") 2>&1

on_error() {
    local exit_code=$?
    local line_number="${1:-unknown}"

    echo
    echo "ERROR: FreeIPA provisioning failed."
    echo "Line: ${line_number}"
    echo "Exit code: ${exit_code}"
    echo "Log: ${LOG_FILE}"
    echo

    systemctl status ipa.service --no-pager -l 2>/dev/null || true
    systemctl status pki-tomcatd@pki-tomcat.service \
        --no-pager -l 2>/dev/null || true

    exit "${exit_code}"
}

trap 'on_error ${LINENO}' ERR

echo "============================================================"
echo "Starting FreeIPA PoC server provisioning"
echo "Hostname: ${FQDN}"
echo "Domain:   ${DOMAIN}"
echo "Realm:    ${REALM}"
echo "Address:  ${SERVER_IP}"
echo "============================================================"

###############################################################################
# Basic validation
###############################################################################

if [[ "${EUID}" -ne 0 ]]; then
    echo "This script must run as root."
    exit 1
fi

if [[ ! "${SERVER_IP}" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Invalid IPv4 address: ${SERVER_IP}"
    exit 1
fi

###############################################################################
# Hostname and local name resolution
###############################################################################

hostnamectl set-hostname "${FQDN}"

# Remove an old entry for the same FQDN if provisioning is rerun.
sed -i "\|[[:space:]]${FQDN}\([[:space:]]\|$\)|d" /etc/hosts

cat >> /etc/hosts <<EOF
${SERVER_IP} ${FQDN} ipa
EOF

echo "Configured hostname and /etc/hosts."

###############################################################################
# Install packages before starting their services
###############################################################################

echo "Installing FreeIPA and supporting packages..."

dnf -y install \
    chrony \
    firewalld \
    ipa-server \
    ipa-server-dns \
    bind-utils \
    curl

systemctl enable --now chronyd
systemctl enable --now firewalld

echo "Required packages and base services are ready."

###############################################################################
# Configure firewall
###############################################################################

firewall-cmd --permanent --add-service=freeipa-4
firewall-cmd --permanent --add-service=dns
firewall-cmd --reload

echo "Firewall rules configured."

###############################################################################
# Install FreeIPA
###############################################################################

if [[ -f /etc/ipa/default.conf ]]; then
    echo "FreeIPA is already configured. Skipping ipa-server-install."
else
    echo "Installing the FreeIPA server. This can take 10-25 minutes..."

    ipa-server-install \
        --unattended \
        --hostname="${FQDN}" \
        --ip-address="${SERVER_IP}" \
        --domain="${DOMAIN}" \
        --realm="${REALM}" \
        --setup-dns \
        --forwarder=1.1.1.1 \
        --auto-reverse \
        --ds-password="${DS_PASSWORD}" \
        --admin-password="${ADMIN_PASSWORD}"

    echo "ipa-server-install completed."
fi

###############################################################################
# Ensure FreeIPA services are started
###############################################################################

echo "Starting FreeIPA services..."

ipactl start 2>/dev/null || true

echo "Waiting for the FreeIPA web service..."

IPA_READY=false

for attempt in $(seq 1 60); do
    if curl \
        --silent \
        --insecure \
        --fail \
        --connect-timeout 5 \
        "https://${FQDN}/ipa/ui/" \
        > /dev/null; then

        IPA_READY=true
        echo "FreeIPA web interface is responding."
        break
    fi

    echo "Waiting for FreeIPA, attempt ${attempt}/60..."
    sleep 10
done

if [[ "${IPA_READY}" != "true" ]]; then
    echo "FreeIPA did not become ready within 10 minutes."
    ipactl status || true
    systemctl status httpd --no-pager -l || true
    systemctl status pki-tomcatd@pki-tomcat.service \
        --no-pager -l || true
    exit 1
fi

###############################################################################
# Obtain an administrator Kerberos ticket
###############################################################################

echo "Obtaining an administrator Kerberos ticket..."

printf '%s\n' "${ADMIN_PASSWORD}" | kinit admin

klist -s || {
    echo "Unable to obtain a Kerberos ticket for admin."
    exit 1
}

###############################################################################
# Create the central test user
###############################################################################

if ipa user-show "${TEST_USER}" > /dev/null 2>&1; then
    echo "User ${TEST_USER} already exists."
else
    echo "Creating the central test user ${TEST_USER}..."

    printf '%s\n%s\n' \
        "${TEST_USER_PASSWORD}" \
        "${TEST_USER_PASSWORD}" |
        ipa user-add "${TEST_USER}" \
            --first="Alice" \
            --last="Tester" \
            --password
fi

###############################################################################
# Create the central administrator group
###############################################################################

if ipa group-show "${ADMIN_GROUP}" > /dev/null 2>&1; then
    echo "Group ${ADMIN_GROUP} already exists."
else
    echo "Creating group ${ADMIN_GROUP}..."

    ipa group-add "${ADMIN_GROUP}" \
        --desc="PoC Linux administrators"
fi

# Check whether the user is already a group member.
if ipa group-show "${ADMIN_GROUP}" --all |
    grep -Eq "Member users:.*(^|, )[[:space:]]*${TEST_USER}([,[:space:]]|$)"; then

    echo "${TEST_USER} is already a member of ${ADMIN_GROUP}."
else
    echo "Adding ${TEST_USER} to ${ADMIN_GROUP}..."

    ipa group-add-member "${ADMIN_GROUP}" \
        --users="${TEST_USER}"
fi

###############################################################################
# Create a central sudo rule
###############################################################################

if ipa sudorule-show "${SUDO_RULE}" > /dev/null 2>&1; then
    echo "Sudo rule ${SUDO_RULE} already exists."
else
    echo "Creating sudo rule ${SUDO_RULE}..."

    ipa sudorule-add "${SUDO_RULE}" \
        --desc="Central sudo access for PoC Linux administrators"
fi

# Apply the rule to every enrolled IPA host.
ipa sudorule-mod "${SUDO_RULE}" \
    --hostcat=all

# Allow every sudo command.
ipa sudorule-mod "${SUDO_RULE}" \
    --cmdcat=all

# Add the central group to the rule. A duplicate membership is harmless.
if ! ipa sudorule-add-user "${SUDO_RULE}" \
    --groups="${ADMIN_GROUP}"; then

    echo "The group may already be assigned to ${SUDO_RULE}; continuing."
fi

# For a controlled PoC, do not request the user's password again for sudo.
# Remove this option if the case study should demonstrate password-protected
# sudo elevation.
if ! ipa sudorule-add-option "${SUDO_RULE}" \
    --sudooption='!authenticate'; then

    echo "The !authenticate option may already exist; continuing."
fi

###############################################################################
# Create evidence and credential files
###############################################################################

cat > /root/POC-CREDENTIALS.txt <<EOF
FreeIPA proof-of-concept

FreeIPA URL: https://${FQDN}/ipa/ui

Administrator username: admin
Administrator password: ${ADMIN_PASSWORD}

Test username: ${TEST_USER}
Initial test password: ${TEST_USER_PASSWORD}

Administrator group: ${ADMIN_GROUP}
Central sudo rule: ${SUDO_RULE}
EOF

chmod 600 /root/POC-CREDENTIALS.txt

cat > /root/POC-VALIDATION.txt <<EOF
FreeIPA PoC validation commands

1. Check FreeIPA services:
   ipactl status

2. Obtain an administrator ticket:
   kinit admin

3. Display the central user:
   ipa user-show ${TEST_USER}

4. Display group membership:
   ipa group-show ${ADMIN_GROUP}

5. Display the central sudo rule:
   ipa sudorule-show ${SUDO_RULE} --all

6. Open the web interface:
   https://${FQDN}/ipa/ui
EOF

chmod 600 /root/POC-VALIDATION.txt

###############################################################################
# Final validation
###############################################################################

echo
echo "Checking FreeIPA service status..."
ipactl status

echo
echo "Checking the HTTPS listener..."

if ! ss -lnt | grep -Eq ':[[:digit:]]*443[[:space:]]'; then
    echo "Port 443 is not listening."
    exit 1
fi

echo
echo "Checking the central user..."
ipa user-show "${TEST_USER}"

echo
echo "Checking the central group..."
ipa group-show "${ADMIN_GROUP}"

echo
echo "Checking the central sudo rule..."
ipa sudorule-show "${SUDO_RULE}" --all

echo
echo "============================================================"
echo "FreeIPA server provisioning completed successfully."
echo "Web interface: https://${FQDN}/ipa/ui"
echo "Credentials:   /root/POC-CREDENTIALS.txt"
echo "Validation:    /root/POC-VALIDATION.txt"
echo "Log:           ${LOG_FILE}"
echo "============================================================"