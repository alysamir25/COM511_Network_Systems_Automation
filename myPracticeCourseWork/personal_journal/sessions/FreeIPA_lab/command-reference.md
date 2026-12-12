# FreeIPA PoC Sandbox: Command Reference

This reference contains only commands used from the creation and operation of the final Rocky Linux 9 sandbox.

## 1. Vagrant environment commands

### Validate the Vagrantfile

```powershell
vagrant validate
```

Checks the Vagrantfile syntax and configuration before creating VMs.

### Show machine state

```powershell
vagrant status
vagrant status ipa
vagrant status client
```

Shows whether each Vagrant machine is created, running, saved or powered off.

### Create and provision the server

```powershell
vagrant up ipa
```

Creates, boots and runs `scripts/server.sh` on the FreeIPA server.

### Create and provision the client

```powershell
vagrant up client
```

Creates, boots and runs `scripts/client.sh`. The server must be healthy first.

### Re-run provisioning

```powershell
vagrant provision ipa
vagrant provision client
```

Reruns the provisioner on an existing VM without recreating it.

### Save build output

```powershell
vagrant up ipa 2>&1 | Tee-Object .\ipa-build.log
vagrant up client 2>&1 | Tee-Object .\client-build.log
vagrant provision ipa 2>&1 | Tee-Object .\ipa-provision.log
vagrant provision client 2>&1 | Tee-Object .\client-provision.log
```

Displays provisioning output and saves a copy for evidence and troubleshooting.

### Open separate SSH sessions

Server terminal:

```powershell
vagrant ssh ipa
```

Client terminal:

```powershell
vagrant ssh client
```

Opens an SSH session to each named VM.

### Run one server command without an interactive session

```powershell
vagrant ssh ipa -c "sudo ipactl status"
```

Runs an IPA service check directly from PowerShell.

### Stop the VMs

```powershell
vagrant halt ipa
vagrant halt client
```

Gracefully shuts down each machine.

### Remove the sandbox VMs

```powershell
vagrant destroy -f client
vagrant destroy -f ipa
```

Deletes the VMs while leaving the Vagrantfile and provisioner scripts intact.

### Clear stale Vagrant state

```powershell
if (Test-Path .\.vagrant) {
    Remove-Item -Recurse -Force .\.vagrant
}
```

Removes local Vagrant machine associations when rebuilding from scratch.

## 2. Windows host configuration and tests

### Hosts-file entries

Add to:

```text
C:\Windows\System32\drivers\etc\hosts
```

```text
192.168.56.10 ipa.poc.test ipa
192.168.56.11 client.poc.test client
```

Provides host-side name resolution for the two private VM addresses.

### Clear the Windows DNS cache

```powershell
ipconfig /flushdns
```

Clears cached name-resolution results after hosts-file changes.

### Test name resolution and reachability

```powershell
ping ipa.poc.test
ping client.poc.test
```

Verifies that each hostname maps to the expected host-only address and responds.

### Test FreeIPA HTTPS

```powershell
Test-NetConnection 192.168.56.10 -Port 443
Test-NetConnection ipa.poc.test -Port 443
```

Confirms that the FreeIPA HTTPS interface is accepting connections.

## 3. Server provisioning commands

These commands are run by `scripts/server.sh`.

### Shell safety and logging

```bash
set -Eeuo pipefail
exec > >(tee -a /var/log/freeipa-poc-provision.log) 2>&1
```

Stops on errors, unset variables and failed pipelines, while saving a log.

### Set the hostname

```bash
hostnamectl set-hostname ipa.poc.test
```

Sets the required server FQDN.

### Add local name resolution

```bash
echo "192.168.56.10 ipa.poc.test ipa" >> /etc/hosts
```

Ensures that the server resolves its own FQDN.

### Install packages

```bash
dnf -y install chrony firewalld ipa-server ipa-server-dns bind-utils curl
```

Installs time synchronization, firewall, FreeIPA, integrated DNS and diagnostic tools.

### Start supporting services

```bash
systemctl enable --now chronyd
systemctl enable --now firewalld
```

Enables and starts time synchronization and the firewall after installation.

### Configure the firewall

```bash
firewall-cmd --permanent --add-service=freeipa-4
firewall-cmd --permanent --add-service=dns
firewall-cmd --reload
```

Opens the standard FreeIPA and DNS services.

### Install the FreeIPA server

```bash
ipa-server-install   --unattended   --hostname="ipa.poc.test"   --ip-address="192.168.56.10"   --domain="poc.test"   --realm="POC.TEST"   --setup-dns   --forwarder=1.1.1.1   --auto-reverse   --ds-password="LabDirectoryPass123!"   --admin-password="LabAdminPass123!"
```

Creates the FreeIPA domain with integrated DNS and Certificate Authority.

### Start and check FreeIPA

```bash
ipactl start
ipactl status
```

Starts the IPA service stack and shows the state of each component.

### Check HTTPS readiness

```bash
curl --silent --insecure --fail --connect-timeout 5 https://ipa.poc.test/ipa/ui/
```

Checks whether the FreeIPA web interface responds.

### Obtain an administrator Kerberos ticket

```bash
printf '%s
' "LabAdminPass123!" | kinit admin
klist -s
```

Obtains and verifies an administrator ticket required for IPA CLI changes.

### Create the central user

```bash
ipa user-show alice
printf 'AlicePass123!
AlicePass123!
' | ipa user-add alice --first=Alice --last=Tester --password
```

Checks for `alice`, then creates the user if absent.

### Create the central group

```bash
ipa group-show linux-admins
ipa group-add linux-admins --desc="PoC Linux administrators"
ipa group-add-member linux-admins --users=alice
```

Creates `linux-admins` and adds Alice as a member.

### Create the centralized sudo rule

```bash
ipa sudorule-show linux-admin-sudo
ipa sudorule-add linux-admin-sudo --desc="Central sudo access for PoC Linux administrators"
ipa sudorule-mod linux-admin-sudo --hostcat=all
ipa sudorule-mod linux-admin-sudo --cmdcat=all
ipa sudorule-add-user linux-admin-sudo --groups=linux-admins
ipa sudorule-add-option linux-admin-sudo --sudooption='!authenticate'
```

Creates a rule permitting members of `linux-admins` to run all commands on all enrolled hosts. `!authenticate` suppresses the additional sudo password prompt in this isolated PoC.

### Check the HTTPS listener

```bash
ss -lnt
```

Displays listening TCP ports, including HTTPS on 443.

## 4. Client provisioning commands

These commands are run by `scripts/client.sh`.

### Set the client hostname

```bash
hostnamectl set-hostname client.poc.test
```

Sets the client FQDN used during enrolment.

### Add local name resolution

```bash
echo "192.168.56.10 ipa.poc.test ipa" >> /etc/hosts
echo "192.168.56.11 client.poc.test client" >> /etc/hosts
```

Allows the client to resolve the FreeIPA server and its own FQDN.

### Install client packages

```bash
dnf -y install chrony curl ipa-client oddjob oddjob-mkhomedir openssh-clients openssh-server sssd-tools sudo
```

Installs enrolment, authentication, SSH, home-directory and sudo dependencies.

### Start supporting services

```bash
systemctl enable --now chronyd
systemctl enable --now sshd
systemctl enable --now oddjobd
```

Starts time synchronization, SSH and automatic home-directory support.

### Validate name resolution and reachability

```bash
getent ahostsv4 ipa.poc.test
ping -c 2 -W 3 192.168.56.10
curl --silent --insecure --fail --connect-timeout 5 https://ipa.poc.test/ipa/ui/
```

Checks server resolution, IP reachability and web-service readiness.

### Check required FreeIPA ports

```bash
timeout 5 bash -c "true > /dev/tcp/192.168.56.10/53"
timeout 5 bash -c "true > /dev/tcp/192.168.56.10/80"
timeout 5 bash -c "true > /dev/tcp/192.168.56.10/88"
timeout 5 bash -c "true > /dev/tcp/192.168.56.10/389"
timeout 5 bash -c "true > /dev/tcp/192.168.56.10/443"
```

Tests DNS, HTTP, Kerberos, LDAP and HTTPS connectivity.

### Enrol the client

```bash
ipa-client-install   --unattended   --hostname="client.poc.test"   --domain="poc.test"   --realm="POC.TEST"   --server="ipa.poc.test"   --principal="admin"   --password="LabAdminPass123!"   --mkhomedir   --force-join   --no-ntp
```

Joins the client to the IPA domain and configures Kerberos, SSSD, PAM and automatic home-directory creation.

### Start and clear SSSD

```bash
systemctl enable sssd
systemctl restart sssd
systemctl is-active --quiet sssd
sss_cache -E
```

Starts SSSD, checks it and clears stale cached identities and policies.

## 5. Completed PoC validation commands

### Check server services

```bash
sudo ipactl status
```

Confirms that the FreeIPA service stack is running.

### Obtain an administrator ticket

```bash
sudo kinit admin
sudo klist
```

Authenticates the administrator for IPA CLI administration and displays the Kerberos ticket.

### Check the central user and group

```bash
sudo ipa user-show alice
sudo ipa group-show linux-admins
```

Confirms that Alice exists and belongs to the central group.

### Resolve Alice on the client

```bash
getent passwd alice
id alice
```

Proves that SSSD retrieves the central account and group information.

### Check client enrolment configuration

```bash
sudo grep -E '^(host|realm|domain|server)' /etc/ipa/default.conf
```

Displays the client's IPA host, realm, domain and server settings.

### Test central authentication

```bash
ssh alice@localhost
```

Performs a real SSH/PAM authentication using the FreeIPA account.

### Validate the authenticated session

```bash
whoami
hostname -f
pwd
```

Shows the authenticated username, client hostname and automatically created home directory.

### Test centralized authorization

```bash
id
sudo -l
sudo whoami
```

Displays central group membership, the FreeIPA sudo rule and successful elevation to root.

## 6. Permission revocation and restoration

### Remove Alice from the administrative group

On the server:

```bash
sudo kinit admin
sudo ipa group-remove-member linux-admins --users=alice
sudo ipa group-show linux-admins
```

Removes the group-based administrative authorization and confirms membership.

### Clear cached policy on the client

```bash
sudo sss_cache -E
sudo systemctl restart sssd
```

Forces the client to retrieve fresh identity and policy information.

### Test revoked permission in a fresh Alice session

```bash
id
sudo -k
sudo -l
```

Confirms that Alice can remain authenticated while losing sudo authorization.

### Restore the permission

On the server:

```bash
sudo ipa group-add-member linux-admins --users=alice
```

On the client:

```bash
sudo sss_cache -E
sudo systemctl restart sssd
```

Then test:

```bash
id
sudo -l
sudo whoami
```

Confirms that centralized group membership restores the sudo permission.
