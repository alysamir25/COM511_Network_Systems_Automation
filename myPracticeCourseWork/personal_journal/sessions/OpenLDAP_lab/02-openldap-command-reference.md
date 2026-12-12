# OpenLDAP Lab: Command Reference and Explanations

This reference collects the commands visible in the retained lab history, explains what each does, and records the relevant result where one was captured.

> **Completeness note:** Some commands from the earliest setup conversations are not preserved in the available history. They are identified as unavailable rather than reconstructed by guesswork. Commands that failed during troubleshooting are included and labelled.

## 1. Initial server and client checks

### Check Ubuntu version

```bash
lsb_release -a
```

**Why:** Displays the Linux distribution and release. The client was identified as Ubuntu 22.04.5 LTS (Jammy).

### Check SSSD version

```bash
sssd --version
```

**Why:** Displays the installed SSSD version. Recorded version: `2.6.3`.

### Check server IP addresses

```bash
hostname -I
```

**Why:** Displays the IP addresses assigned to the current VM.

Recorded server output:

```text
10.0.2.15 192.168.33.253 fd17:625c:f037:2:a00:27ff:fe16:ddef
```

Recorded client output:

```text
10.0.2.15 192.168.33.10 fd17:625c:f037:2:a00:27ff:fe16:ddef
```

### Check LDAP TLS configuration before the change

```bash
sudo slapcat -n 0 | grep -i olcTLS
```

**Why:** Dumps the OpenLDAP configuration database (`-n 0`) and searches for TLS-related attributes. It returned no output before TLS was configured.

### Check whether LDAP is listening on port 389

```bash
sudo ss -ltnp | grep ':389'
```

**Why:** Shows listening TCP sockets and the associated process. The output showed `slapd` listening on IPv4 and IPv6 port `389`.

### Check OpenSSL version

```bash
openssl version
```

**Why:** Confirms the installed OpenSSL version. Recorded result: `OpenSSL 3.0.2 15 Mar 2022`.

---

## 2. LDAP directory and identity commands

### Modify LDAP entries using an LDIF file

```bash
ldapmodify -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/posix-users.ldif
```

**Why:** Applies the LDAP changes contained in `/tmp/posix-users.ldif`.

- `-x`: use simple authentication.
- `-D`: bind using the LDAP administrator DN.
- `-W`: prompt for the bind password.
- `-f`: read changes from the named LDIF file.

The retained output showed modifications to Alice, Bob and Carol:

```text
modifying entry "uid=alice,ou=people,dc=example,dc=com"
modifying entry "uid=bob,ou=people,dc=example,dc=com"
modifying entry "uid=carol,ou=people,dc=example,dc=com"
```

### Generate an LDAP password hash

```bash
slappasswd
```

**Why:** Generates a password hash suitable for an LDAP `userPassword` value. It was used as part of resetting Alice's password.

**Record limitation:** The exact password-update LDIF and exact `ldapmodify` command used for Alice's password reset are not preserved in the available history.

### Check Alice's LDAP authentication through SSSD/PAM

```bash
sudo sssctl user-checks alice -a auth -s su
```

**Why:** Checks Alice's authentication path for the `su` service.

```bash
sudo sssctl user-checks alice -a auth -s su-l
```

**Why:** Checks Alice's authentication path for the login form of `su`.

```bash
sudo sssctl user-checks alice -a acct -s su-l
```

**Why:** Checks the PAM account-management stage for Alice.

Recorded results included:

```text
pam_authenticate for user [alice]: Success
pam_acct_mgmt: Success
```

### Resolve Alice through NSS/SSSD

```bash
getent passwd alice
```

**Why:** Requests Alice's passwd database entry through the Linux name-service switch. This tests whether the client can resolve the LDAP identity.

Recorded result:

```text
alice:*:10001:5001:alice doe:/home/alice:/bin/bash
```

### Clear the SSSD cache

```bash
sudo sss_cache -E
```

**Why:** Invalidates cached SSSD entries so subsequent requests refresh their information from the configured identity provider.

### Display SSSD configuration

```bash
sudo cat /etc/sssd/sssd.conf
```

**Why:** Displays the SSSD configuration so the LDAP URI, search bases and TLS settings can be checked.

### Edit SSSD configuration

```bash
sudo nano /etc/sssd/sssd.conf
```

**Why:** Opens the SSSD configuration for editing.

### Restart SSSD

```bash
sudo systemctl restart sssd
```

**Why:** Restarts SSSD so it reloads its configuration.

### Check SSSD service status

```bash
sudo systemctl status sssd --no-pager
```

**Why:** Checks whether the SSSD service is active and displays status without opening a pager.

---

## 3. Linux login and permissions commands

### SSH login as Alice

```bash
ssh alice@localhost
```

**Why:** Tests whether Alice can log in to the client using her LDAP account through SSH.

### Switch to Alice's login shell

```bash
su - alice
```

**Why:** Switches to Alice and starts a login shell. This tests the Linux PAM/SSSD authentication path.

**Recorded result:** Initially failed, but later succeeded. The cause of the earlier failure was not established.

### Exit the current shell

```bash
exit
```

**Why:** Leaves Alice's shell and returns to the previous account. This was used to return to the local `vagrant` administrator account before installing the CA certificate.

### Display current username

```bash
whoami
```

**Why:** Confirms which user owns the current shell.

### Display UID and group membership

```bash
id
```

**Why:** Displays the current user's UID, primary GID and supplementary groups.

Recorded Alice result:

```text
uid=10001(alice) gid=5001(IT_Admins) groups=5001(IT_Admins)
```

### Display current directory

```bash
pwd
```

**Why:** Prints the current working directory. Alice's login shell opened in `/home/alice`.

### Display group memberships

```bash
groups
```

**Why:** Lists the current user's group memberships. Alice's recorded result was `IT_Admins`.

### Inspect home directory ownership and permissions

```bash
ls -ld /home/alice
```

**Why:** Displays the home directory itself, including its owner, group and permissions.

### Create shared IT administrators directory

```bash
sudo mkdir -p /srv/IT_Admins
```

**Why:** Creates the shared directory. `-p` avoids an error if the directory already exists and creates parent directories if required.

### Set directory owner and group

```bash
sudo chown root:IT_Admins /srv/IT_Admins
```

**Why:** Sets `root` as owner and `IT_Admins` as the owning group.

### Set directory permissions and setgid

```bash
sudo chmod 2770 /srv/IT_Admins
```

**Why:** Gives owner and group full access, denies access to others, and sets the setgid bit so newly created items inherit the directory's group.

### Enter the shared directory

```bash
cd /srv/IT_Admins
```

**Why:** Tests whether the current user has directory traversal permission.

### Create a test file

```bash
touch alice-test.txt
```

**Why:** Tests write permission by creating an empty file.

### List directory contents

```bash
ls -l
```

**Why:** Displays files, ownership, group and permissions in the directory.

**Recorded results:** Alice and Bob could access the directory. Carol received `Permission denied`, as expected for a user outside `IT_Admins`.

---

## 4. TLS directory and certificate commands

The following commands were run on the LDAP server unless stated otherwise.

### Create the TLS directory

```bash
sudo mkdir -p /etc/ldap/tls
```

**Why:** Creates a dedicated directory for the CA and LDAP server certificate files.

### Set directory ownership

```bash
sudo chown openldap:openldap /etc/ldap/tls
```

**Why:** Makes the OpenLDAP service account the owner of the TLS directory.

### Restrict directory permissions

```bash
sudo chmod 750 /etc/ldap/tls
```

**Why:** Grants full access to the owner, read and traversal access to the group, and no access to other users.

### Create the lab Certificate Authority

```bash
sudo openssl req -x509 -new -nodes \
  -keyout /etc/ldap/tls/ca.key \
  -out /etc/ldap/tls/ca.crt \
  -days 365 \
  -newkey rsa:4096 \
  -sha256 \
  -subj "/CN=OpenLDAP Lab CA"
```

**Why:** Creates a self-signed lab CA certificate and its private key.

- `req`: certificate request/certificate generation command.
- `-x509`: output a self-signed X.509 certificate.
- `-new`: create a new request/certificate.
- `-nodes`: do not encrypt the generated private key with a passphrase.
- `-keyout`: output path for the private key.
- `-out`: output path for the certificate.
- `-days 365`: certificate validity period.
- `-newkey rsa:4096`: create a 4096-bit RSA key.
- `-sha256`: use SHA-256.
- `-subj`: set the certificate subject.

Files created:

- `ca.key`: CA private key.
- `ca.crt`: CA certificate to trust on the client.

### Protect the CA private key

```bash
sudo chown root:root /etc/ldap/tls/ca.key
sudo chmod 600 /etc/ldap/tls/ca.key
```

**Why:** Restricts ownership and read/write access for the sensitive CA private key. The CA private key must not be copied to the LDAP client.

### Generate LDAP server private key and CSR

```bash
sudo openssl req -new \
  -newkey rsa:2048 -nodes \
  -keyout /etc/ldap/tls/ldap.key \
  -out /etc/ldap/tls/ldap.csr \
  -subj "/CN=ldap"
```

**Why:** Creates a 2048-bit RSA server private key and a Certificate Signing Request for the LDAP server.

Files created:

- `ldap.key`: LDAP server private key.
- `ldap.csr`: certificate request to be signed by the CA.

### Set LDAP private key ownership and permissions

```bash
sudo chown openldap:openldap /etc/ldap/tls/ldap.key
sudo chmod 600 /etc/ldap/tls/ldap.key
```

**Why:** Allows the LDAP service account to access the server key while preventing other users from reading it.

### First certificate-signing command (failed)

```bash
sudo openssl x509 -req \
  -in /etc/ldap/tls/ldap.csr \
  -CA /etc/ldap/tls/ca.crt \
  -CAkey /etc/ldap/tls/ca.key \
  -CAcreateserial \
  -out /etc/ldap/tls/ldap.crt \
  -days 365 \
  -sha256 \
  -extfile <(printf "subjectAltName=IP:192.168.33.253,DNS:ldap")
```

**Why:** Attempted to sign the server CSR and include the server IP and DNS name as SAN values.

**Result:** Failed because OpenSSL could not open `/dev/fd/63`, which was created by shell process substitution.

### Create a certificate extensions file

```bash
sudo nano /etc/ldap/tls/extensions.cnf
```

**Why:** Creates/edits a normal file containing certificate extensions. The file contained:

```ini
subjectAltName = IP:192.168.33.253,DNS:ldap
```

### Sign the LDAP server certificate (successful method)

```bash
sudo openssl x509 -req \
  -in /etc/ldap/tls/ldap.csr \
  -CA /etc/ldap/tls/ca.crt \
  -CAkey /etc/ldap/tls/ca.key \
  -CAcreateserial \
  -out /etc/ldap/tls/ldap.crt \
  -days 365 \
  -sha256 \
  -extfile /etc/ldap/tls/extensions.cnf
```

**Why:** Signs the CSR with the lab CA and includes the required Subject Alternative Name extension.

### Set server certificate ownership and permissions

```bash
sudo chown openldap:openldap /etc/ldap/tls/ldap.crt
sudo chmod 644 /etc/ldap/tls/ldap.crt
```

**Why:** Makes the certificate readable by the LDAP service while allowing the service account to own it. The certificate is public information; the private key is not.

### Verify the server certificate

```bash
sudo openssl x509 -in /etc/ldap/tls/ldap.crt -noout -subject -issuer -ext subjectAltName
```

**Why:** Displays the certificate subject, issuer and SAN extension without printing the full certificate.

Successful output:

```text
subject=CN = ldap
issuer=CN = OpenLDAP Lab CA
X509v3 Subject Alternative Name:
    IP Address:192.168.33.253, DNS:ldap
```

The same command without `sudo` initially failed because the ordinary user could not traverse/read the protected directory. Running it with `sudo` succeeded.

### Modify the OpenLDAP dynamic configuration

```bash
sudo ldapmodify -Y EXTERNAL -H ldapi:///
```

**Why:** Opens a local LDAP connection through the Unix-domain socket and uses SASL EXTERNAL peer credentials. The following LDIF was entered interactively:

```ldif
dn: cn=config
changetype: modify
replace: olcTLSCACertificateFile
olcTLSCACertificateFile: /etc/ldap/tls/ca.crt
-
replace: olcTLSCertificateFile
olcTLSCertificateFile: /etc/ldap/tls/ldap.crt
-
replace: olcTLSCertificateKeyFile
olcTLSCertificateKeyFile: /etc/ldap/tls/ldap.key
```

**Why each attribute matters:**

- `olcTLSCACertificateFile`: tells `slapd` which CA certificate file to use.
- `olcTLSCertificateFile`: tells `slapd` which server certificate to present.
- `olcTLSCertificateKeyFile`: tells `slapd` which private key corresponds to the server certificate.

The command returned `modifying entry "cn=config"`.

### Restart OpenLDAP

```bash
sudo systemctl restart slapd
```

**Why:** Restarts the LDAP service so it loads the TLS configuration.

### Check OpenLDAP status

```bash
sudo systemctl status slapd --no-pager
```

**Why:** Checks that `slapd` is active after the restart. The user confirmed it was running.

### First StartTLS test (failed because of file access)

```bash
LDAPTLS_CACERT=/etc/ldap/tls/ca.crt ldapwhoami -x -ZZ -H ldap://192.168.33.253
```

**Why:** Attempts an anonymous LDAP operation while requiring StartTLS (`-ZZ`) and using the lab CA certificate for server verification.

**Result:** `ldap_start_tls: Connect error (-11)`. The ordinary `vagrant` account could not access the CA certificate in the protected directory.

### Inspect TLS directory permissions

```bash
sudo ls -ld /etc/ldap/tls
sudo ls -l /etc/ldap/tls
```

**Why:** Displays the TLS directory's permissions and the ownership/modes of its contents. This was used to investigate certificate access.

### Inspect OpenLDAP logs

```bash
sudo journalctl -u slapd -n 30 --no-pager
```

**Why:** Displays the latest 30 journal entries for `slapd` to look for service and TLS errors. The retained conversation does not contain the output of this command.

### Repeat StartTLS test with sufficient file access (successful)

```bash
sudo env LDAPTLS_CACERT=/etc/ldap/tls/ca.crt ldapwhoami -x -ZZ -H ldap://192.168.33.253
```

**Why:** Runs the test with elevated privileges so the process can read the CA certificate.

Successful result:

```text
anonymous
```

This verified a StartTLS connection and certificate validation for this direct test.

---

## 5. Transfer and install the CA certificate on the client

### Copy the public CA certificate to a temporary location on the server

```bash
sudo cp /etc/ldap/tls/ca.crt /tmp/ldap-lab-ca.crt
sudo chmod 644 /tmp/ldap-lab-ca.crt
```

**Why:** Places a readable copy of the public CA certificate in `/tmp` for transfer. The CA private key was not copied.

### First SCP attempt (wrong client IP)

```bash
scp /tmp/ldap-lab-ca.crt vagrant@192.168.33.254:/tmp/
```

**Result:** Failed with `No route to host`. The client IP had not yet been checked.

### Check client IP

Run on `ldap-client`:

```bash
hostname -I
```

**Why:** Determines the correct address for SCP. The client lab-network address was `192.168.33.10`.

### Transfer the CA certificate (successful)

Run on the LDAP server:

```bash
scp /tmp/ldap-lab-ca.crt vagrant@192.168.33.10:/tmp/
```

**Why:** Copies the public CA certificate to the client's `/tmp` directory using SSH file transfer.

The SSH host-key authenticity prompt was accepted, and the transfer succeeded.

### Install the CA certificate on the client

Run on `ldap-client` as the local administrator:

```bash
sudo cp /tmp/ldap-lab-ca.crt /usr/local/share/ca-certificates/ldap-lab-ca.crt
```

**Why:** Installs the lab CA certificate into Ubuntu's local CA certificate directory.

The first attempt was made as Alice and failed because Alice was not in the local `sudoers` configuration. The user exited Alice's shell and repeated the operation as `vagrant`.

### Update Ubuntu's trusted CA store

```bash
sudo update-ca-certificates
```

**Why:** Rebuilds the system CA certificate links/bundle after adding a local CA.

Recorded result:

```text
1 added, 0 removed; done.
```

---

## 6. Configure and test SSSD over StartTLS

### Edit SSSD configuration

```bash
sudo nano /etc/sssd/sssd.conf
```

**Why:** Edits the client configuration to use StartTLS and require certificate verification.

Final TLS settings:

```ini
ldap_id_use_start_tls = true
ldap_tls_cacert = /etc/ssl/certs/ldap-lab-ca.pem
ldap_tls_reqcert = demand
```

The previous setting below was removed:

```ini
ldap_auth_disable_tls_never_use_in_production = true
```

### Display SSSD configuration for review

```bash
sudo cat /etc/sssd/sssd.conf
```

**Why:** Checks the final configuration text before restarting SSSD.

### Restart SSSD

```bash
sudo systemctl restart sssd
```

**Why:** Applies the updated SSSD configuration.

### Check SSSD service status

```bash
sudo systemctl status sssd --no-pager
```

**Why:** Verifies that SSSD is running. The user confirmed it was.

### Clear cached identity information

```bash
sudo sss_cache -E
```

**Why:** Invalidates the SSSD cache so subsequent lookups refresh data from the configured LDAP provider.

### Restart SSSD after cache clearing

```bash
sudo systemctl restart sssd
```

**Why:** Restarts the daemon after cache invalidation.

### Resolve Alice after clearing the cache

```bash
getent passwd alice
```

**Why:** Tests whether the client can still retrieve Alice's passwd entry after the cache-clearing and restart sequence.

Recorded result:

```text
alice:*:10001:5001:alice doe:/home/alice:/bin/bash
```

This is supporting evidence of successful lookup. `getent` alone is not a packet-level demonstration of TLS.

### Authenticate Alice directly over StartTLS

```bash
ldapwhoami -x -ZZ \
  -H ldap://192.168.33.253 \
  -D "uid=alice,ou=people,dc=example,dc=com" -W
```

**Why:** Authenticates using Alice's LDAP DN and password while requiring StartTLS.

- `-x`: simple authentication.
- `-ZZ`: require StartTLS to succeed.
- `-H`: LDAP server URI.
- `-D`: Alice's bind DN.
- `-W`: prompt for Alice's LDAP password.

Successful result:

```text
dn:uid=alice,ou=people,dc=example,dc=com
```

### Final Linux authentication test

```bash
su - alice
```

**Why:** Tests the Linux PAM/SSSD login route after StartTLS was enabled. The user confirmed that this test succeeded.

---

## 7. Important configuration snippets

### SSSD configuration used in the lab

```ini
[sssd]
config_file_version = 2
services = nss, pam
domains = LDAP

[domain/LDAP]
id_provider = ldap
auth_provider = ldap
chpass_provider = ldap

ldap_uri = ldap://192.168.33.253
ldap_search_base = dc=example,dc=com

ldap_user_search_base = ou=people,dc=example,dc=com
ldap_group_search_base = ou=linuxgroups,dc=example,dc=com

ldap_schema = rfc2307
ldap_id_mapping = False

cache_credentials = True
enumerate = True

ldap_id_use_start_tls = true
ldap_tls_cacert = /etc/ssl/certs/ldap-lab-ca.pem
ldap_tls_reqcert = demand
```

### TLS files on the LDAP server

| File | Purpose | Recorded ownership/mode |
|---|---|---|
| `/etc/ldap/tls/ca.key` | Lab CA private key | `root:root`, `600` |
| `/etc/ldap/tls/ca.crt` | Lab CA certificate | `root:root`, `644` |
| `/etc/ldap/tls/ldap.key` | LDAP server private key | `openldap:openldap`, `600` |
| `/etc/ldap/tls/ldap.csr` | Server Certificate Signing Request | `root:root`, `644` in recorded listing |
| `/etc/ldap/tls/ldap.crt` | LDAP server certificate | `openldap:openldap`, `644` |
| `/etc/ldap/tls/extensions.cnf` | SAN extension configuration | `root:root`, `644` |

The TLS directory was `openldap:openldap` with mode `750`.

### TLS files on the client

| File | Purpose |
|---|---|
| `/usr/local/share/ca-certificates/ldap-lab-ca.crt` | Installed local CA certificate |
| `/etc/ssl/certs/ldap-lab-ca.pem` | CA path configured in SSSD |

---

## 8. Commands that are not recoverable from the retained history

The following activities were completed or discussed, but their exact original commands/configuration contents are not available in the retained conversation:

1. Initial Vagrant VM creation and provisioning commands.
2. Initial OpenLDAP package installation and `dpkg-reconfigure slapd` answers, if used.
3. Exact commands used to create the `ou=people` and `ou=linuxgroups` entries.
4. Exact LDIF contents and commands used to create all eight users and three groups.
5. Exact command and LDIF used to reset Alice's password.
6. Exact package-installation commands for SSSD, LDAP utilities and PAM integration.
7. The complete original contents of `/etc/nsswitch.conf`, `/etc/pam.d/common-auth`, `/etc/pam.d/common-account` and `/etc/pam.d/common-session` at the moment each was configured.

These are deliberately not filled in with guessed commands.
