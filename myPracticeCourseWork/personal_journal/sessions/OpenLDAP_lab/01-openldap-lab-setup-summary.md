# OpenLDAP Lab: Setup Summary

## Project overview

**Purpose:** Build a central LDAP identity service, connect an Ubuntu Linux client to it, authenticate centrally managed users, apply group-based filesystem permissions, and secure LDAP communication using StartTLS.

**Environment:** Two Ubuntu virtual machines managed with Vagrant/VirtualBox.

| Machine | Hostname | Role | Lab-network IP |
|---|---|---|---|
| LDAP server | `ldap` | Central directory and authentication server | `192.168.33.253` |
| LDAP client | `ldap-client` | Ubuntu client using LDAP identities | `192.168.33.10` |

Both VMs also showed `10.0.2.15` on a NAT interface. The `192.168.33.x` addresses were used for communication between the VMs.

**LDAP directory details**

- Base DN: `dc=example,dc=com`
- Users OU: `ou=people,dc=example,dc=com`
- Groups OU: `ou=linuxgroups,dc=example,dc=com`
- LDAP server URI used by the client: `ldap://192.168.33.253`
- LDAP port: `389`
- Client operating system: Ubuntu 22.04.5 LTS (Jammy)
- SSSD version recorded on the client: `2.6.3`

> **Record limitation:** The earliest setup conversations are not fully available in the retained history. This document reconstructs the confirmed setup and results. Exact initial package-installation commands and some early configuration commands are listed as unavailable rather than guessed.

---

## Setup, in numbered order

### 1. Prepare the virtual machines

Two Ubuntu VMs were used:

- `ldap`: OpenLDAP server.
- `ldap-client`: client that retrieves identities and authenticates users against the server.

The server's lab-network address was `192.168.33.253`; the client's was `192.168.33.10`.

### 2. Configure the OpenLDAP server

OpenLDAP (`slapd`) was configured on the server with the directory base `dc=example,dc=com`.

The directory was organised into:

- `ou=people` for user entries.
- `ou=linuxgroups` for group entries.

The server was later confirmed to be listening on TCP port `389`.

**Exact original installation/configuration commands:** Not available in the retained conversation history.

### 3. Create LDAP users and groups

Eight LDAP users were created: Alice, Bob, Carol, Dave, Eve, Frank, George and Henry.

Three groups were used:

- `IT_Admins`
- `Staff`
- `Managers`

Confirmed memberships relevant to the access-control exercise:

- Alice belonged to `IT_Admins`.
- Bob belonged to `IT_Admins`.
- Carol belonged to `Staff`.

Alice's confirmed LDAP attributes included:

| Attribute | Value |
|---|---|
| DN | `uid=alice,ou=people,dc=example,dc=com` |
| UID number | `10001` |
| Primary GID | `5001` (`IT_Admins`) |
| GECOS | `alice doe` |
| Home directory | `/home/alice` |
| Login shell | `/bin/bash` |

The user entries were created or modified with LDIF. A retained command used `/tmp/posix-users.ldif` to modify Alice, Bob and Carol. The exact original commands and LDIF contents used to create every group and all eight users are not fully preserved.

### 4. Configure the LDAP client with SSSD

The Ubuntu client used SSSD (System Security Services Daemon) to retrieve user and group information from LDAP and to authenticate users.

The final SSSD configuration, before the TLS changes, included:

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
```

The client used:

- **SSSD** for LDAP identity and authentication integration.
- **NSS** so Linux commands could resolve LDAP users and groups.
- **PAM** so Linux login services could use SSSD for authentication and account checks.
- **pam_mkhomedir** to create a user's home directory at login when it did not already exist.

The exact initial package-installation commands and the complete original PAM configuration are not available in the retained history.

### 5. Verify LDAP identity lookup

The command `getent passwd alice` returned:

```text
alice:*:10001:5001:alice doe:/home/alice:/bin/bash
```

This demonstrated that the client could resolve Alice's LDAP identity through the Linux name-service lookup path.

### 6. Test authentication

Alice was tested using LDAP authentication utilities, SSH and `su`.

- `ldapwhoami` eventually authenticated Alice successfully.
- `ssh alice@localhost` succeeded.
- `su - alice` initially failed, then later succeeded.

The exact cause of the earlier `su` failure was not established. The later SSH login did not prove that creation of an SSH key caused `su` to work. SSH keys are separate from LDAP TLS certificates and from the PAM authentication path used by `su`.

### 7. Verify the home directory and identity

After logging in as Alice, the following results were recorded:

```text
whoami
alice

id
uid=10001(alice) gid=5001(IT_Admins) groups=5001(IT_Admins)

pwd
/home/alice

groups
IT_Admins
```

The home directory permissions were shown as:

```text
drwxr-x--- 3 alice IT_Admins 4096 Dec 10 08:24 /home/alice
```

This confirmed Alice's identity, group membership and home directory. Automatic home-directory creation was successfully demonstrated.

### 8. Demonstrate group-based filesystem access

A shared directory was created for the `IT_Admins` group:

```bash
sudo mkdir -p /srv/IT_Admins
sudo chown root:IT_Admins /srv/IT_Admins
sudo chmod 2770 /srv/IT_Admins
```

Results:

- Alice could enter the directory and create `alice-test.txt`.
- Bob could enter the directory because he was also a member of `IT_Admins`.
- Carol received `Permission denied` because she belonged to `Staff`, not `IT_Admins`.

The `2` in permission mode `2770` sets the setgid bit on the directory. New files and subdirectories inherit the directory's group.

### 9. Check the LDAP server before configuring TLS

The server was checked for existing TLS settings and for its listening port.

- No `olcTLS` settings were found in the LDAP configuration database.
- `slapd` was listening on TCP port `389`.
- OpenSSL version recorded: `OpenSSL 3.0.2 15 Mar 2022`.

### 10. Create a lab Certificate Authority

A lab CA was created with OpenSSL.

Files:

- `/etc/ldap/tls/ca.key`: CA private key.
- `/etc/ldap/tls/ca.crt`: CA public certificate.

The CA private key was owned by `root` and set to mode `600`. It was not transferred to the client.

### 11. Generate the LDAP server key and certificate request

The server key and CSR were created:

- `/etc/ldap/tls/ldap.key`: LDAP server private key.
- `/etc/ldap/tls/ldap.csr`: Certificate Signing Request.

The private key was owned by `openldap:openldap` and set to mode `600`.

### 12. Sign the LDAP server certificate

The CSR was signed by the lab CA to produce:

- `/etc/ldap/tls/ldap.crt`: LDAP server certificate.

The certificate was issued with these Subject Alternative Names (SANs):

- IP address: `192.168.33.253`
- DNS name: `ldap`

The first signing attempt failed because process substitution using `/dev/fd/63` was not accessible to OpenSSL in that shell context. The problem was corrected by putting the SAN extension in `/etc/ldap/tls/extensions.cnf` and passing that file to OpenSSL.

The final certificate verification output was:

```text
subject=CN = ldap
issuer=CN = OpenLDAP Lab CA
X509v3 Subject Alternative Name:
    IP Address:192.168.33.253, DNS:ldap
```

### 13. Configure OpenLDAP to use the TLS certificates

The dynamic configuration database (`cn=config`) was modified using the local LDAP Unix-domain socket and SASL EXTERNAL authentication.

The three settings were:

```text
olcTLSCACertificateFile: /etc/ldap/tls/ca.crt
olcTLSCertificateFile: /etc/ldap/tls/ldap.crt
olcTLSCertificateKeyFile: /etc/ldap/tls/ldap.key
```

OpenLDAP accepted the modification. The `slapd` service was restarted and confirmed active.

### 14. Test StartTLS on the LDAP server

The first test, run as the ordinary `vagrant` user, failed because that user could not access the CA certificate inside the protected `/etc/ldap/tls` directory.

The test succeeded when run with `sudo` and the CA certificate explicitly supplied. The successful output was:

```text
anonymous
```

The `-ZZ` option requires StartTLS to succeed. The successful result demonstrated a StartTLS connection with CA verification for that test.

### 15. Transfer the CA certificate to the client

The public CA certificate was copied to `/tmp/ldap-lab-ca.crt` on the server and transferred with SCP.

The first transfer attempt used `192.168.33.254`, which was incorrect and unreachable. The client's actual lab-network address was checked and found to be `192.168.33.10`. The transfer then succeeded.

Only the public CA certificate was transferred. The CA private key was not transferred.

### 16. Install the CA certificate on the client

On `ldap-client`, the CA certificate was copied to:

```text
/usr/local/share/ca-certificates/ldap-lab-ca.crt
```

Then Ubuntu's certificate store was updated with `update-ca-certificates`.

The command reported:

```text
1 added, 0 removed; done.
```

The first attempt to run the installation as Alice failed because Alice was not in the local `sudoers` configuration. The operation was repeated from the local `vagrant` administrator account and succeeded.

### 17. Enable StartTLS and certificate verification in SSSD

The following settings were added to `/etc/sssd/sssd.conf`:

```ini
ldap_id_use_start_tls = true
ldap_tls_cacert = /etc/ssl/certs/ldap-lab-ca.pem
ldap_tls_reqcert = demand
```

The previous setting below was removed:

```ini
ldap_auth_disable_tls_never_use_in_production = true
```

Meaning:

- `ldap_id_use_start_tls = true` enables StartTLS for LDAP identity lookups.
- `ldap_tls_cacert` points to the trusted CA certificate.
- `ldap_tls_reqcert = demand` requires the server certificate to pass validation.

The rest of the LDAP and SSSD configuration was retained.

### 18. Restart SSSD and test identity lookup

SSSD was restarted. Its cache was cleared with `sss_cache -E`, SSSD was restarted again, and `getent passwd alice` was repeated.

Alice's account information was returned after the cache-clearing and restart sequence:

```text
alice:*:10001:5001:alice doe:/home/alice:/bin/bash
```

This was evidence that the client continued to resolve Alice after the SSSD cache was cleared. It is not, on its own, a packet-level proof of the transport used by SSSD.

### 19. Authenticate Alice directly over StartTLS

The `ldapwhoami` command was run with `-ZZ`, Alice's DN and her LDAP password.

Successful output:

```text
dn:uid=alice,ou=people,dc=example,dc=com
```

This confirmed Alice's direct LDAP authentication over a StartTLS connection with certificate verification.

### 20. Perform the final Linux login test

The final `su - alice` test succeeded after StartTLS was configured.

This confirmed that the existing Linux SSSD/PAM login path continued to work after the TLS configuration was enabled.

---

## Final status

**Educational proof of concept: functionally completed.**

Confirmed:

- OpenLDAP server and Ubuntu client integration.
- Eight LDAP user accounts and three groups were used in the lab.
- SSSD/NSS/PAM integration.
- LDAP user lookup and authentication.
- Automatic home-directory creation.
- Group-based filesystem access control.
- Lab CA and LDAP server certificate creation.
- StartTLS configured on LDAP port `389`.
- CA certificate installed on the client.
- SSSD configured to require certificate verification.
- Direct Alice LDAP authentication over StartTLS.
- Final Alice Linux login through `su` succeeded.

### Limitations and security notes

- This was an isolated educational lab, not a production deployment.
- LDAPS on port `636` was not configured or tested. The lab used StartTLS on port `389`.
- The certificates were created with a validity period of 365 days.
- Production use would require managed CA/key protection, certificate renewal and revocation processes, backup, monitoring and broader security review.
- The exact cause of the earlier `su` failure remains unknown.
- No packet capture or SSSD debug trace was saved to independently inspect the SSSD TLS session.
- No production deployment or production security assessment was performed.
