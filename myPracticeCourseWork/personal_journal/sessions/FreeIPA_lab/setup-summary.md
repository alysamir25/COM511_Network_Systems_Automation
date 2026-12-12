# FreeIPA PoC Sandbox: Setup Summary

## 1. Objective

Create a lightweight proof of concept demonstrating central Linux identity, authentication and permissions using two Rocky Linux 9 virtual machines.

The completed sandbox proves that:

1. A user is created centrally in FreeIPA.
2. A separate Linux client retrieves that identity through SSSD.
3. The user authenticates to the client using the centrally managed password.
4. FreeIPA group membership supplies centrally managed sudo permission.

## 2. Final sandbox architecture

| Vagrant machine | Hostname | IP address | Resources | Purpose |
|---|---|---:|---:|---|
| `ipa` | `ipa.poc.test` | `192.168.56.10` | 2 CPUs, 4 GB RAM | FreeIPA, DNS, LDAP, Kerberos, CA, web UI and policy |
| `client` | `client.poc.test` | `192.168.56.11` | 1 CPU, 2 GB RAM | Enrolled Linux client using SSSD, PAM and centralized sudo |

Domain details:

```text
DNS domain: poc.test
Kerberos realm: POC.TEST
FreeIPA server: ipa.poc.test
FreeIPA client: client.poc.test
```

Only two VMs were required. The server provides the central identity service, while the separate client proves that another system can consume the identity and permission policies.

## 3. Sandbox file structure

```text
FreeIPA_lab/
├── Vagrantfile
└── scripts/
    ├── server.sh
    └── client.sh
```

The Vagrantfile defines both machines in one multi-machine environment. The two VMs can still be controlled and accessed from separate PowerShell terminals.

## 4. Vagrantfile configuration

The Vagrantfile was configured to:

1. Use the `boxomatic/rocky-9` Vagrant box.
2. Define `ipa` as the primary server VM.
3. Define `client` as the enrolled Linux client.
4. Assign static host-only addresses.
5. Allocate 4 GB RAM and two CPUs to FreeIPA.
6. Allocate 2 GB RAM and one CPU to the client.
7. Disable the permanent `/vagrant` shared folder.
8. Allow Vagrant to assign unique VirtualBox names, avoiding name collisions.
9. Upload and execute separate shell provisioners for each VM.
10. Increase boot, SSH and graceful-shutdown timeouts for lengthy FreeIPA installation.

## 5. Server provisioning

The `scripts/server.sh` provisioner performs the following:

1. Validates the domain, realm, IP address and password arguments.
2. Sets the hostname to `ipa.poc.test`.
3. Adds the server record to `/etc/hosts`.
4. Installs `chrony`, `firewalld`, `ipa-server`, `ipa-server-dns`, `bind-utils` and `curl`.
5. Starts `chronyd` and `firewalld` after installing the packages.
6. Opens the FreeIPA and DNS firewall services.
7. Runs unattended `ipa-server-install` with integrated DNS and CA.
8. Waits for the HTTPS web interface to respond.
9. Obtains an administrator Kerberos ticket.
10. Creates the central user `alice`.
11. Creates the central group `linux-admins`.
12. Adds `alice` to `linux-admins`.
13. Creates the central sudo rule `linux-admin-sudo`.
14. Applies the rule to all IPA hosts and all commands.
15. Assigns `linux-admins` to the rule.
16. Validates FreeIPA services, HTTPS, the user, group and sudo rule.
17. Saves logs and validation notes under `/var/log` and `/root`.

## 6. Client provisioning

The `scripts/client.sh` provisioner performs the following:

1. Validates its input parameters.
2. Detects the client private IP address.
3. Sets the hostname to `client.poc.test`.
4. Adds server and client records to `/etc/hosts`.
5. Installs `chrony`, `curl`, `ipa-client`, `oddjob`, `oddjob-mkhomedir`, OpenSSH, SSSD tools and sudo.
6. Starts `chronyd`, `sshd` and `oddjobd`.
7. Enables password-based SSH authentication for the isolated PoC.
8. Checks server name resolution and reachability.
9. Waits for the FreeIPA HTTPS service.
10. Checks DNS, HTTP, Kerberos, LDAP and HTTPS ports.
11. Enrols the client using `ipa-client-install`.
12. Starts and checks SSSD.
13. Clears stale SSSD caches.
14. Waits until `alice` resolves through SSSD.
15. Validates Kerberos and IPA client configuration.

## 7. Build order

The server was created first because client enrolment depends on the server's DNS, LDAP, Kerberos and HTTPS services.

### Server terminal

```powershell
vagrant up ipa
vagrant ssh ipa
```

### Client terminal

After the server completed successfully:

```powershell
vagrant up client
vagrant ssh client
```

Each VM was then kept open in a separate terminal.

## 8. Windows hosts-file configuration

The following entries were added to:

```text
C:\Windows\System32\drivers\etc\hosts
```

Entries:

```text
192.168.56.10 ipa.poc.test ipa
192.168.56.11 client.poc.test client
```

The FreeIPA web interface was then opened at:

```text
https://ipa.poc.test/ipa/ui
```

The administrator login succeeded.

## 9. Central identity validation

On the server:

```bash
sudo kinit admin
sudo ipa user-show alice
sudo ipa group-show linux-admins
```

Results:

1. The central user `alice` existed.
2. The central group `linux-admins` existed.
3. `alice` was a member of `linux-admins`.

## 10. Client identity-resolution validation

On the client:

```bash
getent passwd alice
id alice
```

Results:

1. Both commands successfully resolved `alice`.
2. The client retrieved the account through SSSD.
3. The identity included the central `linux-admins` group.
4. No separate local `alice` account had to be manually created.

## 11. Central authentication validation

On the client:

```bash
ssh alice@localhost
```

Result: the SSH login succeeded using the centrally managed FreeIPA account and password.

Useful session evidence:

```bash
whoami
hostname -f
pwd
```

Expected results:

```text
alice
client.poc.test
/home/alice
```

## 12. Central authorization validation

Inside Alice's client session:

```bash
id
sudo -l
sudo whoami
```

Results:

1. `id` included `linux-admins`.
2. `sudo -l` displayed the centrally supplied FreeIPA sudo permission.
3. `sudo whoami` returned `root`.

## 13. Recommended revocation test

Remove Alice from the group on the server:

```bash
sudo ipa group-remove-member linux-admins --users=alice
```

Clear the client cache:

```bash
sudo sss_cache -E
sudo systemctl restart sssd
```

Start a fresh Alice session and test:

```bash
id
sudo -k
sudo -l
```

Expected result: Alice should still be able to authenticate, but Alice should no longer have sudo permission.

Restore the permission on the server:

```bash
sudo ipa group-add-member linux-admins --users=alice
```

Clear the SSSD cache again and verify that the sudo permission returns.

## 14. Final result

The sandbox successfully proved:

- Central user and group management.
- Client enrolment into the IPA domain.
- Central identity resolution through SSSD.
- Central password authentication through SSH/PAM/Kerberos.
- Central group-based sudo authorization.
- No need to create the user or edit sudoers locally on the client.
