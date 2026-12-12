[Personal Learning Record](../../personal_journal/personal_journal.md) | [Session Notes](../sessions/README.md) 

# OpenLDAP Lab: Session Learning Record

## Session/project details

**Practical exercise:** Centralised Linux authentication using OpenLDAP, SSSD, PAM, NSS and StartTLS.

**Environment:** Ubuntu 22.04.5 LTS client and Ubuntu LDAP server running as virtual machines under Vagrant/VirtualBox.

**Purpose:** Configure a central LDAP directory, connect a Linux client, authenticate directory users, apply group-based filesystem access and secure LDAP communications using certificates and StartTLS.

---

## 1. Topics covered

1. **LDAP directory services:** How LDAP stores and provides centrally managed identity information.
2. **OpenLDAP server administration:** Configuring the `slapd` service and its directory configuration.
3. **LDAP directory structure:** Distinguished Names (DNs), Base DNs and Organisational Units (OUs).
4. **LDAP users and groups:** Creating directory entries and using POSIX attributes such as `uidNumber`, `gidNumber`, `homeDirectory` and `loginShell`.
5. **LDIF:** Using LDAP Data Interchange Format to add or modify directory records.
6. **SSSD:** Connecting Linux systems to an LDAP identity provider.
7. **NSS:** Resolving LDAP user and group information through standard Linux name-service lookups.
8. **PAM:** Integrating LDAP authentication into Linux login services.
9. **Automatic home directories:** Using `pam_mkhomedir` to create home directories when users log in.
10. **Linux access control:** Applying ownership, group permissions and the setgid bit to shared directories.
11. **PKI:** Understanding Certificate Authorities, public/private keys, CSRs and X.509 certificates.
12. **OpenSSL:** Creating a lab CA, generating a server certificate request and signing a server certificate.
13. **TLS and StartTLS:** Encrypting LDAP communications while using the LDAP port `389`.
14. **Certificate verification:** Installing the CA certificate on the client and requiring certificate validation.
15. **Troubleshooting:** Investigating service status, file permissions, authentication issues, incorrect IP addresses and certificate errors.

---

## 2. Personal notes and research following the session

### Technologies researched and their relevance

| Technology | Research focus | Connection to this practical |
|---|---|---|
| OpenLDAP | LDAP directories, server configuration and TLS | Provides the central directory containing users and groups |
| SSSD | LDAP identity and authentication providers | Connects the Ubuntu client to the LDAP server |
| NSS | User and group lookups | Allows Linux to resolve LDAP users and groups |
| PAM | Linux authentication modules | Allows LDAP users to authenticate to Linux services |
| LDIF | LDAP Data Interchange Format | Used to create and modify LDAP directory entries |
| OpenSSL | Certificate and key generation | Used to create the CA and server certificate |
| X.509 | Digital certificate format and validation | Used to identify and verify the LDAP server |
| StartTLS | Securing LDAP connections | Upgrades an LDAP connection to encrypted TLS on port 389 |
| SCP | Secure file transfer | Used to transfer the public CA certificate to the client |

### Useful technical documentation

These official or standards-based references are suitable for follow-up research:

- [RFC 4513: Lightweight Directory Access Protocol (LDAP), Authentication Methods and Security Mechanisms](https://www.rfc-editor.org/rfc/rfc4513)
- [OpenLDAP Administrator's Guide](https://www.openldap.org/doc/admin26/)
- [OpenLDAP Administrator's Guide: TLS](https://www.openldap.org/doc/admin26/tls.html)
- [Ubuntu Jammy SSSD LDAP manual page](https://manpages.ubuntu.com/manpages/jammy/en/man5/sssd-ldap.5.html)
- [OpenSSL 3.0 `req` documentation](https://docs.openssl.org/3.0/man1/openssl-req/)
- [OpenSSL 3.0 `x509` documentation](https://docs.openssl.org/3.0/man1/openssl-x509/)

### Relevant class sessions

The exact class session numbers and titles were not available in the retained lab history. They should be checked against the course timetable or learning materials rather than guessed.

The course topics most relevant to this proposal/lab are:

- Linux user and group administration.
- Directory services and centralised authentication.
- Linux authentication using PAM and NSS.
- Network communication and secure protocols.
- Public Key Infrastructure and TLS certificates.
- File permissions and access control.

**Personal research note:** I investigated how LDAP centralises identity management, how SSSD integrates Linux clients with LDAP, and how certificates and StartTLS protect communications between the LDAP server and client.

---

## 3. Exercises and results

| No. | Exercise | Result/evidence |
|---:|---|---|
| 1 | Prepare the LDAP server and Ubuntu client VMs | Two VMs used: `ldap` and `ldap-client` |
| 2 | Configure OpenLDAP | LDAP service active and listening on port `389` |
| 3 | Create LDAP users and groups | Eight users and three groups used in the lab |
| 4 | Configure POSIX user attributes | Alice resolved with UID `10001`, GID `5001`, home `/home/alice` and shell `/bin/bash` |
| 5 | Configure SSSD on the client | Client connected to LDAP at `192.168.33.253` |
| 6 | Integrate SSSD with NSS/PAM | LDAP account lookup and authentication succeeded |
| 7 | Test Alice's account lookup | `getent passwd alice` returned Alice's account details |
| 8 | Test LDAP authentication | `ldapwhoami` authenticated Alice successfully |
| 9 | Test SSH login | `ssh alice@localhost` succeeded |
| 10 | Test `su` login | Initially failed, later succeeded; original failure cause remains unknown |
| 11 | Test automatic home directory creation | Alice's `/home/alice` directory existed after login with expected ownership |
| 12 | Configure group-based shared directory | `/srv/IT_Admins` created with group ownership and setgid permissions |
| 13 | Test authorised group members | Alice and Bob accessed the directory successfully |
| 14 | Test unauthorised group member | Carol received `Permission denied`, as expected |
| 15 | Create a lab Certificate Authority | `ca.key` and `ca.crt` generated |
| 16 | Generate LDAP server key and CSR | `ldap.key` and `ldap.csr` generated |
| 17 | Sign the LDAP server certificate | `ldap.crt` signed by the lab CA with IP and DNS SANs |
| 18 | Configure OpenLDAP TLS settings | `cn=config` accepted the CA, certificate and key paths |
| 19 | Restart OpenLDAP | `slapd` confirmed active and running |
| 20 | Test StartTLS on the LDAP server | Direct StartTLS test succeeded and returned `anonymous` |
| 21 | Transfer/install CA on the client | SCP and `update-ca-certificates` succeeded; one CA was added |
| 22 | Configure SSSD StartTLS | StartTLS enabled and certificate verification set to `demand` |
| 23 | Clear SSSD cache and test identity lookup | Alice still resolved after cache invalidation and SSSD restart |
| 24 | Authenticate Alice directly over StartTLS | `ldapwhoami` returned Alice's DN successfully |
| 25 | Perform final Linux authentication test | `su - alice` succeeded with the TLS configuration enabled |

### Selected command evidence

**LDAP account lookup**

```text
$ getent passwd alice
alice:*:10001:5001:alice doe:/home/alice:/bin/bash
```

**Alice's Linux identity**

```text
$ whoami
alice

$ id
uid=10001(alice) gid=5001(IT_Admins) groups=5001(IT_Admins)
```

**Expected access-control denial for Carol**

```text
-bash: cd: /srv/IT_Admins: Permission denied
```

**Verified server certificate identity**

```text
subject=CN = ldap
issuer=CN = OpenLDAP Lab CA
X509v3 Subject Alternative Name:
    IP Address:192.168.33.253, DNS:ldap
```

**StartTLS connection test**

```text
$ sudo env LDAPTLS_CACERT=/etc/ldap/tls/ca.crt ldapwhoami -x -ZZ -H ldap://192.168.33.253
anonymous
```

**Alice authenticated over StartTLS**

```text
$ ldapwhoami -x -ZZ -H ldap://192.168.33.253 -D "uid=alice,ou=people,dc=example,dc=com" -W
dn:uid=alice,ou=people,dc=example,dc=com
```

**CA installed on Ubuntu client**

```text
1 added, 0 removed; done.
```

### Screenshots and notes

No actual screenshot files were supplied in the conversation. Capture screenshots directly from the VMs and attach them to the course record. Recommended evidence:

1. LDAP server directory entries showing users and groups.
2. Client `getent passwd alice` output.
3. Alice's `id` output showing `IT_Admins` membership.
4. Alice and Bob accessing `/srv/IT_Admins` and Carol receiving `Permission denied`.
5. OpenSSL certificate verification output showing subject, issuer and SAN.
6. Successful StartTLS test returning `anonymous`.
7. Successful Alice `ldapwhoami` test over StartTLS.
8. Successful final `su - alice` test followed by `whoami` and `id`.

The command outputs included in this document are recorded text evidence from the lab conversation, not screenshots.

---

## 4. Summary of learning

During this practical session, I learned how to configure a centralised authentication system using OpenLDAP and integrate an Ubuntu Linux client with it.

I learned how LDAP stores user and group information in a directory structure and how attributes such as UID, GID, home directory and login shell allow Linux to recognise centrally managed accounts.

I gained practical experience configuring SSSD, NSS and PAM to allow LDAP users to authenticate and access Linux resources without creating separate local accounts.

I also learned how Linux group memberships and file permissions can control access to shared directories. I demonstrated this by allowing Alice and Bob, who belong to the `IT_Admins` group, to access a shared directory while denying access to Carol, who belongs to `Staff`.

An important part of the exercise was securing LDAP communications. I learned how to generate a Certificate Authority, create a server private key and certificate request, sign the server certificate, configure OpenLDAP to use TLS and install the trusted CA certificate on the client.

I successfully configured StartTLS on port `389` and enabled certificate verification in SSSD. I then tested direct LDAP authentication and the Linux authentication path through SSSD and PAM.

The practical exercise helped me understand the difference between centralised identity management, authentication, authorisation and encrypted communications.

The main outcome was a working proof of concept demonstrating centralised Linux authentication with group-based access control and encrypted LDAP communication.

---

## 5. Final project status and limitations

**Status: Educational proof of concept functionally completed.**

Confirmed working:

- OpenLDAP server and Ubuntu client integration.
- Eight LDAP users and three groups used in the lab.
- SSSD/NSS/PAM integration.
- LDAP user lookup and authentication.
- Automatic home-directory creation.
- Group-based filesystem access control.
- Lab CA and LDAP server certificate creation.
- StartTLS configured on LDAP port `389`.
- CA certificate installed on the client.
- SSSD configured to require certificate verification.
- Direct Alice LDAP authentication over StartTLS.
- Final Alice login through `su` succeeded.

Limitations:

- This was an isolated educational lab, not a production deployment.
- LDAPS on port `636` was not configured or tested. The exercise used StartTLS on port `389`.
- The certificates were created with a validity period of 365 days.
- Production use would require managed CA and private-key protection, certificate renewal and revocation processes, backups, monitoring and a broader security review.
- The precise cause of the earlier `su` authentication failure remains unknown.
- No packet capture or SSSD debug trace was saved to independently inspect the SSSD TLS session.
- No production deployment or production security assessment was performed.
