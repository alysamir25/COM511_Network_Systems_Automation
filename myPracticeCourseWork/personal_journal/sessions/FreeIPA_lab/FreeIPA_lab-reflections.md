[Personal Learning Record](../../personal_journal/personal_journal.md) | [Session Notes](../sessions/README.md) 

# FreeIPA_lab

## Topics covered
*What topics were covered in this session*

1. **Vagrant multi-machine environments**
   - Defining two related Rocky Linux 9 machines in one Vagrantfile.
   - Managing the server and client independently.
   - Using separate PowerShell and SSH terminals for each VM.

2. **FreeIPA server deployment**
   - Installing FreeIPA with integrated DNS and Certificate Authority.
   - Configuring the DNS domain `poc.test` and Kerberos realm `POC.TEST`.
   - Accessing the FreeIPA command line and administrative web interface.

3. **Linux client enrolment**
   - Joining `client.poc.test` to the IPA domain.
   - Configuring SSSD, PAM, Kerberos and automatic home-directory creation.
   - Validating the client configuration in `/etc/ipa/default.conf`.

4. **Central identity management**
   - Creating the user `alice` in one central location.
   - Creating the group `linux-admins`.
   - Assigning Alice to the group.

5. **Central authentication**
   - Resolving Alice from the client with `getent` and `id`.
   - Performing a real SSH login as Alice.
   - Verifying the authenticated user, hostname and home directory.

6. **Central authorization**
   - Creating the `linux-admin-sudo` rule.
   - Associating the rule with `linux-admins`.
   - Confirming that `sudo -l` retrieved the central rule.
   - Confirming that `sudo whoami` returned `root`.

7. **Networking and supporting services**
   - Static host-only IP addresses.
   - Windows and Linux hosts-file entries.
   - DNS, LDAP, Kerberos, HTTP and HTTPS connectivity.
   - Time synchronization with `chronyd`.

8. **Provisioning reliability**
   - Installing packages before enabling services.
   - Waiting for the FreeIPA HTTPS interface before enrolling the client.
   - Making scripts safer to rerun through existence checks.
   - Saving provisioning logs and validation notes.
   

## Personal Notes and research following this session
*Which class sessions and personal research refers to technology in this proposal. Link to examples.*

### Links to class work

The following links should be connected to the exact class-session titles in the coursework record:

1. **Vagrant fundamentals and provisioning**
   - Relevant to the Vagrant examples under `session1/vagrant-examples` and `session2/vagrant-examples`.
   - This lab extends those examples by defining two cooperating machines with separate provisioners.

2. **Linux networking**
   - Relevant to private addressing, host-only adapters, FQDNs, name resolution and application-port tests.
   - The lab used `192.168.56.10/24` for the server and `192.168.56.11/24` for the client.

3. **Directory and identity services**
   - Related to the existing `OpenLDAP_lab` coursework.
   - FreeIPA adds Kerberos, host enrolment, SSSD integration, DNS, a certificate authority and central authorization policy to LDAP-based identity storage.

4. **Automation and repeatable infrastructure**
   - The Vagrantfile and shell scripts document the infrastructure as code.
   - A destroyed VM can be recreated from the same definitions.

5. **Security and access control**
   - The lab demonstrates the difference between identity, authentication and authorization.
   - The `linux-admins` group applies least-privilege concepts by granting administrative rights through a central policy rather than editing each client locally.

### Research links

- [FreeIPA documentation](https://freeipa.readthedocs.io/)
- [FreeIPA: Identity, Policy, Audit](https://www.freeipa.org/index)
- [Red Hat Enterprise Linux 9: Installing Identity Management](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/epub/installing_identity_management/installing-the-ansible-freeipa-package_server-ansible)
- [HashiCorp Vagrant multi-machine documentation](https://developer.hashicorp.com/vagrant/docs/multi-machine)
- [SSSD project](https://github.com/SSSD/sssd)
- [SSSD sudo manual](https://jhrozek.fedorapeople.org/sssd/2.2.0/man/sssd-sudo.5.html)

### Further personal research

1. Compare FreeIPA HBAC rules with sudo rules.
2. Test central revocation and measure SSSD cache delay.
3. Add a second client to show one identity working across multiple machines.
4. Add a FreeIPA replica to test service continuity.
5. Investigate FreeIPA trust with Microsoft Active Directory.
6. Move lab passwords out of the Vagrantfile into environment variables or a secret-management tool.
7. Research FreeIPA backup and recovery for integrated DNS and CA services.


## Exercises and results
*What exercises did you complete. What results. Screen shots and notes*

### Exercise 1: Create a two-VM Vagrant sandbox

**Exercise:** Define a Rocky Linux 9 FreeIPA server and client in one Vagrantfile.

**Result:** Both VMs were created and ran successfully in VirtualBox.

**Suggested screenshot:**

```powershell
vagrant status
```

Expected evidence:

```text
ipa       running (virtualbox)
client    running (virtualbox)
```

### Exercise 2: Provision the FreeIPA server

**Exercise:** Install and configure FreeIPA, integrated DNS, Kerberos, LDAP, CA and the web interface.

**Result:** The administrative interface opened at `https://ipa.poc.test/ipa/ui`, and the administrator login succeeded.

**Suggested screenshots and notes:**

- FreeIPA dashboard after login.
- Output of `sudo ipactl status`.
- Note that the server used `192.168.56.10` and `ipa.poc.test`.

### Exercise 3: Enrol a Linux client

**Exercise:** Join `client.poc.test` to the `POC.TEST` realm.

**Result:** The client enrolled successfully and SSSD was able to communicate with FreeIPA.

**Suggested screenshot:**

```bash
sudo grep -E '^(host|realm|domain|server)' /etc/ipa/default.conf
```

### Exercise 4: Validate the central user and group

**Exercise:** Query `alice` and `linux-admins` on the IPA server.

**Commands:**

```bash
sudo ipa user-show alice
sudo ipa group-show linux-admins
```

**Result:** Alice existed centrally and appeared as a member of `linux-admins`.

**Suggested screenshots:**

- Alice in the FreeIPA web UI.
- `linux-admins` membership in the web UI or terminal.

### Exercise 5: Validate client identity resolution

**Exercise:** Resolve the central user on the separate Linux client.

**Commands:**

```bash
getent passwd alice
id alice
```

**Result:** Both commands succeeded. The client retrieved Alice and the central group membership through SSSD.

**Suggested screenshot:** A client terminal showing both successful commands.

### Exercise 6: Validate central authentication

**Exercise:** Log into the client as Alice.

**Command:**

```bash
ssh alice@localhost
```

**Result:** The SSH login succeeded using the centrally managed credential.

**Suggested screenshot:**

```bash
whoami
hostname -f
pwd
```

Expected evidence:

```text
alice
client.poc.test
/home/alice
```

### Exercise 7: Validate central permissions

**Exercise:** Test the FreeIPA sudo rule inside Alice's session.

**Commands:**

```bash
id
sudo -l
sudo whoami
```

**Result:** All checks succeeded. Alice had the `linux-admins` group, received the central sudo rule, and elevated to root.

**Suggested screenshot:** One terminal view containing all three commands and the `root` result.

### Exercise 8: Permission-revocation test

**Exercise:** Remove Alice from `linux-admins`, clear the SSSD cache, and open a fresh session.

**Expected result:** Alice should continue to authenticate but should lose sudo authorization. Re-adding Alice to the group should restore the permission.

**Suggested evidence:**

1. Before removal: `sudo whoami` returns `root`.
2. After removal: `sudo -l` reports that Alice has no allowed sudo commands.
3. After restoration: `sudo whoami` returns `root` again.

Do not label this exercise as completed unless the removal, cache refresh, fresh login and restoration were actually performed.



## Summary of learning
*What did you learn through these exercises*

The sandbox demonstrated the complete central access-control chain rather than only showing a working web interface.

- **Identity:** FreeIPA stored Alice's user and group information.
- **Identity resolution:** SSSD made that central identity visible on the client.
- **Authentication:** Alice used the central password to log into the client through SSH and PAM/Kerberos.
- **Authorization:** Membership of `linux-admins` supplied a central sudo rule.
- **Privilege:** `sudo whoami` confirmed that the policy allowed elevation to root.

The most important result is that no local Alice account and no local sudoers edit were needed on the client. The user and permission were managed once on FreeIPA and consumed by the enrolled Linux system.

The two-machine design was sufficient for this proof of concept because it represented both sides of the process: a central authority and an independent client. Additional machines would be needed only for objectives such as multiple-client consistency, Active Directory trust, replication, high availability or failover.
