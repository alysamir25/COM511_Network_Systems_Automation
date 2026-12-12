# Lightweight FreeIPA proof-of-concept sandbox

This lab uses **two Rocky Linux 9 VMs**:

| VM | Address | Resources | Purpose |
|---|---|---:|---|
| `ipa.poc.test` | `192.168.56.10` | 2 CPUs, 4 GB RAM | FreeIPA, DNS, LDAP, Kerberos, CA, policy and web UI |
| `client.poc.test` | `192.168.56.11` | 1 CPU, 1.5 GB RAM | Proves central login, HBAC and sudo policy consumption |

Total assigned RAM while both are running: **5.5 GB**. Do not reduce the server below 4 GB unless the host is constrained and you accept slower or unreliable Dogtag CA startup.

## Prerequisites

- Windows host with VirtualBox and Vagrant
- At least 7 GB free host RAM and approximately 15 GB free disk
- No host/VPN conflict with `192.168.56.0/24`

## Lab-only credentials

- FreeIPA administrator: `admin`
- Administrator password: `LabAdminPass123!`
- Test user: `alice`
- Initial user password: `AlicePass123!`

These are deliberately visible lab credentials. Do not reuse them outside this isolated sandbox.

## Build in the required order

Run from this directory in PowerShell:

```powershell
vagrant up ipa
```

The first server build normally takes 10-25 minutes. Wait for `FreeIPA server provisioning completed.` Then run:

```powershell
vagrant up client
```

Do not use plain `vagrant up` for the first build. Starting the client only after the server avoids a race during IPA enrolment.

## Windows hosts entry

Open `C:\Windows\System32\drivers\etc\hosts` as Administrator and add:

```text
192.168.56.10 ipa.poc.test ipa
192.168.56.11 client.poc.test client
```

Open <https://ipa.poc.test/ipa/ui> and sign in as `admin`.

## PoC validation

### 1. Confirm IPA services

```powershell
vagrant ssh ipa -c "sudo ipactl status"
```

### 2. Confirm the client resolves the central account

```powershell
vagrant ssh client -c "getent passwd alice"
```

### 3. Test central authentication

Start a client shell:

```powershell
vagrant ssh client
```

Then use a real SSH login to exercise SSSD/PAM:

```bash
ssh alice@localhost
```

Use `AlicePass123!`. FreeIPA may require the initial password to be changed on first login. Choose a new lab password when prompted.

### 4. Test centralized authorization

As `alice` on the client:

```bash
id
sudo -l
sudo whoami
```

Expected evidence:

- `id` shows IPA identity/group data, including `linux-admins`.
- `sudo -l` shows centrally supplied permissions.
- `sudo whoami` returns `root`.

### 5. Demonstrate revocation

On the server:

```powershell
vagrant ssh ipa
```

Then:

```bash
sudo -i
kinit admin
ipa group-remove-member linux-admins --users=alice
```

Back on the client, allow the SSSD cache to expire or clear it:

```bash
sudo sss_cache -E
sudo -l
```

`alice` should no longer receive the `linux-admin-sudo` rule. Re-add the user with:

```bash
ipa group-add-member linux-admins --users=alice
```

## Useful lifecycle commands

```powershell
vagrant status
vagrant halt
vagrant up ipa
vagrant up client
vagrant destroy -f client
vagrant destroy -f ipa
```

## Scope

This PoC deliberately omits Active Directory trust, an IPA replica and clustering. Those are availability/interoperability extensions, not prerequisites for proving central Linux authentication and authorization.
