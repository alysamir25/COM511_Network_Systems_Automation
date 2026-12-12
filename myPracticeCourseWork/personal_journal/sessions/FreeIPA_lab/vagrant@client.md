Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

```
PS C:\Users\Admin> cd "C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\FreeIPA_lab"
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\FreeIPA_lab> vagrant up client
Bringing machine 'client' up with 'virtualbox' provider...
==> client: Checking if box 'boxomatic/rocky-9' version '20260917.0.1' is up to date...
==> client: There was a problem while downloading the metadata for your box
==> client: to check for updates. This is not an error, since it is usuallydue
==> client: to temporary network problems. This is just a warning. The problem
==> client: encountered was:
==> client:
==> client: Could not resolve host: vagrantcloud.com
==> client:
==> client: If you want to check for box updates, verify your network connection
==> client: is valid and try again.
==> client: Fixed port collision for 22 => 2222. Now on port 2202.
==> client: Clearing any previously set network interfaces...
==> client: Preparing network interfaces based on configuration...
    client: Adapter 1: nat
    client: Adapter 2: hostonly
==> client: Forwarding ports...
    client: 22 (guest) => 2202 (host) (adapter 1)
==> client: Running 'pre-boot' VM customizations...
==> client: Booting VM...
==> client: Waiting for machine to boot. This may take a few minutes...
    client: SSH address: 127.0.0.1:2202
    client: SSH username: vagrant
    client: SSH auth method: private key
    client: Warning: Connection timeout. Retrying...
    client: Warning: Connection reset. Retrying...
    client: Warning: Connection aborted. Retrying...
    client:
    client: Vagrant insecure key detected. Vagrant will automatically replace
    client: this with a newly generated keypair for better security.
    client:
    client: Inserting generated public key within guest...
    client: Removing insecure key from the guest if it's present...
    client: Key inserted! Disconnecting and reconnecting using new SSH key...
==> client: Machine booted and ready!
==> client: Checking for guest additions in VM...
==> client: Setting hostname...
==> client: Configuring and enabling network interfaces...
==> client: Running provisioner: Enrol Rocky Linux client with FreeIPA (shell)...
    client: Running: script: Enrol Rocky Linux client with FreeIPA
    client: ============================================================
    client: Starting FreeIPA PoC client provisioning
    client: Client:     client.poc.test
    client: IPA server: ipa.poc.test
    client: Domain:     poc.test
    client: Realm:      POC.TEST
    client: ============================================================
    client: Detected client address: 192.168.56.11
    client: Configured hostname and /etc/hosts.
    client: Installing FreeIPA client packages...
    client: Extra Packages for Enterprise Linux 9 - x86_64  379 kB/s |  20 MB     00:55
    client: Extra Packages for Enterprise Linux 9 openh264  974  B/s | 2.5 kB     00:02
    client: Rocky Linux 9 - BaseOS                          371 kB/s |  11 MB     00:29
    client: Rocky Linux 9 - AppStream                       325 kB/s |  16 MB     00:50
    client: Rocky Linux 9 - Extras                           10 kB/s |  18 kB     00:01
    client: Last metadata expiration check: 0:00:01 ago on Fri 11 Dec 2026 08:59:07 AM -03.
    client: Package curl-7.76.1-40.el9_8.5.x86_64 is already installed.
    client: Package openssh-clients-9.9p1-9.el9_8.rocky.0.1.x86_64 is already installed.
    client: Package openssh-server-9.9p1-9.el9_8.rocky.0.1.x86_64 is already installed.
    client: Package sudo-1.9.17p2-3.el9_8.x86_64 is already installed.
    client: Dependencies resolved.
    client: ================================================================================
    client:  Package                      Arch   VersionRepo       Size
    client: ================================================================================
    client: Installing:
    client:  chrony                       x86_64 4.8-1.el9baseos    347 k
    client:  ipa-client                   x86_64 4.13.4-1.el9_9.2appstream 135 k
    client:  oddjob                       x86_64 0.34.7-7.el9appstream  63 k
    client:  oddjob-mkhomedir             x86_64 0.34.7-7.el9appstream  26 k
    client:  sssd-tools                   x86_64 2.9.9-3.el9baseos    160 k
    client: Upgrading:
    client:  audit                        x86_64 3.1.5-9.el9baseos    253 k
    client:  audit-libs                   x86_64 3.1.5-9.el9baseos    121 k
    client:  curl                         x86_64 7.76.1-44.el9_9.1baseos    294 k
    client:  dbus-libs                    x86_64 1:1.12.20-10.el9baseos    151 k
    client:  krb5-libs                    x86_64 1.21.1-10.el9_9.2baseos    759 k
    client:  libcurl                      x86_64 7.76.1-44.el9_9.1baseos    286 k
    client:  libldb                       x86_64 4.24.5-2.el9baseos    181 k
    client:  libsss_certmap               x86_64 2.9.9-3.el9baseos     87 k
    client:  libsss_idmap                 x86_64 2.9.9-3.el9baseos     38 k
    client:  libsss_nss_idmap             x86_64 2.9.9-3.el9baseos     42 k
    client:  libsss_sudo                  x86_64 2.9.9-3.el9baseos     32 k
    client:  libtalloc                    x86_64 2.4.4-1.el9baseos     33 k
    client:  libtdb                       x86_64 1.4.15-1.el9baseos     53 k
    client:  openssh                      x86_64 9.9p1-17.el9_9.rocky.0.1baseos    423 k
    client:  openssh-clients              x86_64 9.9p1-17.el9_9.rocky.0.1baseos    771 k
    client:  openssh-server               x86_64 9.9p1-17.el9_9.rocky.0.1baseos    547 k
    client:  openssl                      x86_64 1:3.5.10-1.el9_9baseos    1.4 M
    client:  openssl-devel                x86_64 1:3.5.10-1.el9_9appstream 3.5 M
    client:  openssl-fips-provider        x86_64 1:3.5.10-1.el9_9baseos    817 k
    client:  openssl-libs                 x86_64 1:3.5.10-1.el9_9baseos    2.3 M
    client:  policycoreutils              x86_64 3.6-9.el9baseos    205 k
    client:  sssd-client                  x86_64 2.9.9-3.el9baseos    152 k
    client:  sssd-common                  x86_64 2.9.9-3.el9baseos    1.6 M
    client:  sssd-kcm                     x86_64 2.9.9-3.el9baseos    106 k
    client:  sudo                         x86_64 1.9.17p2-4.el9_9.3baseos    1.3 M
    client: Installing dependencies:
    client:  augeas-libs                  x86_64 1.14.1-3.el9appstream 373 k
    client:  autofs                       x86_64 1:5.1.7-68.el9baseos    365 k
    client:  bind-libs                    x86_64 32:9.16.50-12.el9_9.1appstream 1.3 M
    client:  bind-license                 noarch 32:9.16.50-12.el9_9.1appstream  15 k
    client:  bind-utils                   x86_64 32:9.16.50-12.el9_9.1appstream 206 k
    client:  certmonger                   x86_64 0.79.21-1.el9appstream 601 k
    client:  checkpolicy                  x86_64 3.6-1.el9appstream 352 k
    client:  cyrus-sasl-gssapi            x86_64 2.1.27-22.el9_7baseos     24 k
    client:  dbus-tools                   x86_64 1:1.12.20-10.el9baseos     50 k
    client:  fstrm                        x86_64 0.6.1-3.el9appstream  27 k
    client:  gssproxy                     x86_64 0.8.4-7.el9baseos    108 k
    client:  ipa-client-common            noarch 4.13.4-1.el9_9.2appstream  46 k
    client:  ipa-common                   noarch 4.13.4-1.el9_9.2appstream 816 k
    client:  ipa-selinux                  noarch 4.13.4-1.el9_9.2appstream  41 k
    client:  krb5-pkinit                  x86_64 1.21.1-10.el9_9.2baseos     61 k
    client:  krb5-workstation             x86_64 1.21.1-10.el9_9.2baseos    498 k
    client:  libev                        x86_64 4.33-6.el9baseos     51 k
    client:  libicu                       x86_64 67.1-10.el9_6baseos    9.6 M
    client:  libipa_hbac                  x86_64 2.9.9-3.el9baseos     32 k
    client:  libjose                      x86_64 14-1.el9appstream  63 k
    client:  libkadm5                     x86_64 1.21.1-10.el9_9.2baseos     78 k
    client:  libmaxminddb                 x86_64 1.5.2-4.el9appstream  32 k
    client:  libnfsidmap                  x86_64 1:2.5.4-45.el9baseos     60 k
    client:  libsss_autofs                x86_64 2.9.9-3.el9baseos     35 k
    client:  libtirpc                     x86_64 1.3.3-9.el9baseos     93 k
    client:  libuv                        x86_64 1:1.42.0-2.el9_4appstream 146 k
    client:  libverto-libev               x86_64 0.3.2-3.el9baseos     13 k
    client:  libwbclient                  x86_64 4.24.5-2.el9baseos     43 k
    client:  nfs-utils                    x86_64 1:2.5.4-45.el9baseos    434 k
    client:  nspr                         x86_64 4.39.0-5.el9_8appstream 134 k
    client:  nss                          x86_64 3.124.0-5.el9_8appstream 726 k
    client:  nss-softokn                  x86_64 3.124.0-5.el9_8appstream 411 k
    client:  nss-softokn-freebl           x86_64 3.124.0-5.el9_8appstream 381 k
    client:  nss-sysinit                  x86_64 3.124.0-5.el9_8appstream  18 k
    client:  nss-tools                    x86_64 3.124.0-5.el9_8appstream 434 k
    client:  nss-util                     x86_64 3.124.0-5.el9_8appstream  90 k
    client:  policycoreutils-python-utils noarch 3.6-9.el9appstream  70 k
    client:  protobuf-c                   x86_64 1.3.3-13.el9baseos     34 k
    client:  python3-argcomplete          noarch 1.12.0-5.el9.0.1appstream  70 k
    client:  python3-audit                x86_64 3.1.5-9.el9appstream  82 k
    client:  python3-augeas               noarch 0.5.0-25.el9appstream  27 k
    client:  python3-babel                noarch 2.9.1-2.el9appstream 5.8 M
    client:  python3-cffi                 x86_64 1.14.5-5.el9baseos    241 k
    client:  python3-chardet              noarch 4.0.0-5.el9baseos    209 k
    client:  python3-cryptography         x86_64 36.0.1-5.el9_6baseos    1.2 M
    client:  python3-decorator            noarch 4.4.2-6.el9.0.1baseos     27 k
    client:  python3-distro               noarch 1.5.0-7.el9appstream  36 k
    client:  python3-dns                  noarch 2.6.1-3.el9baseos    407 k
    client:  python3-gssapi               x86_64 1.6.9-5.el9appstream 457 k
    client:  python3-idna                 noarch 2.10-8.el9_8baseos     97 k
    client:  python3-ipaclient            noarch 4.13.4-1.el9_9.2appstream 503 k
    client:  python3-ipalib               noarch 4.13.4-1.el9_9.2appstream 614 k
    client:  python3-jinja2               noarch 2.11.3-8.el9_5appstream 228 k
    client:  python3-jwcrypto             noarch 1.6.1-1.el9_9appstream 108 k
    client:  python3-ldap                 x86_64 3.4.7-1.el9appstream 215 k
    client:  python3-libipa_hbac          x86_64 2.9.9-3.el9baseos     27 k
    client:  python3-libsemanage          x86_64 3.6-5.el9_6appstream  78 k
    client:  python3-markupsafe           x86_64 1.1.1-12.el9appstream  32 k
    client:  python3-netaddr              noarch 0.10.1-3.el9appstream 1.5 M
    client:  python3-netifaces            x86_64 0.10.6-15.el9appstream  23 k
    client:  python3-ply                  noarch 3.11-14.el9.0.1baseos    103 k
    client:  python3-policycoreutils      noarch 3.6-9.el9appstream 2.0 M
    client:  python3-pyasn1               noarch 0.6.4-1.el9_9.4appstream 138 k
    client:  python3-pyasn1-modules       noarch 0.6.4-1.el9_9.4appstream 249 k
    client:  python3-pycparser            noarch 2.20-6.el9baseos    124 k
    client:  python3-pysocks              noarch 1.7.1-12.el9.0.1baseos     34 k
    client:  python3-pytz                 noarch 2021.1-5.el9appstream  47 k
    client:  python3-pyusb                noarch 1.0.2-13.el9appstream  83 k
    client:  python3-pyyaml               x86_64 5.4.1-6.el9baseos    191 k
    client:  python3-qrcode               noarch 8.0-2.el9appstream  93 k
    client:  python3-requests             noarch 2.25.1-10.el9_6baseos    115 k
    client:  python3-setools              x86_64 4.4.4-1.el9baseos    551 k
    client:  python3-setuptools           noarch 53.0.0-15.el9baseos    831 k
    client:  python3-sss                  x86_64 2.9.9-3.el9baseos     28 k
    client:  python3-sss-murmur           x86_64 2.9.9-3.el9baseos     16 k
    client:  python3-sssdconfig           noarch 2.9.9-3.el9baseos     58 k
    client:  python3-urllib3              noarch 1.26.5-8.el9_8.2baseos    193 k
    client:  python3-yubico               noarch 1.3.3-7.el9appstream  60 k
    client:  quota                        x86_64 1:4.09-4.el9baseos    188 k
    client:  quota-nls                    noarch 1:4.09-4.el9baseos     76 k
    client:  rpcbind                      x86_64 1.2.6-7.el9_8.1baseos     55 k
    client:  samba-client-libs            x86_64 4.24.5-2.el9baseos    3.1 M
    client:  samba-common                 noarch 4.24.5-2.el9baseos    180 k
    client:  samba-core-libs              x86_64 4.24.5-2.el9baseos    483 k
    client:  samba-ndr-libs               x86_64 4.24.5-2.el9baseos    1.2 M
    client:  sssd-common-pac              x86_64 2.9.9-3.el9baseos     93 k
    client:  sssd-dbus                    x86_64 2.9.9-3.el9baseos    132 k
    client:  sssd-idp                     x86_64 2.9.9-3.el9appstream  39 k
    client:  sssd-ipa                     x86_64 2.9.9-3.el9baseos    285 k
    client:  sssd-krb5                    x86_64 2.9.9-3.el9baseos     69 k
    client:  sssd-krb5-common             x86_64 2.9.9-3.el9baseos     92 k
    client:  sssd-nfs-idmap               x86_64 2.9.9-3.el9baseos     36 k
    client: Installing weak dependencies:
    client:  sssd-passkey                 x86_64 2.9.9-3.el9baseos     44 k
    client:
    client: Transaction Summary
    client: ================================================================================
    client: Install  98 Packages
    client: Upgrade  25 Packages
    client:
    client: Total download size: 56 M
    client: Downloading Packages:
    client: (1/123): cyrus-sasl-gssapi-2.1.27-22.el9_7.x86_  13 kB/s |  24 kB     00:01
    client: (2/123): autofs-5.1.7-68.el9.x86_64.rpm          97 kB/s | 365 kB     00:03
    client: (3/123): chrony-4.8-1.el9.x86_64.rpm             86 kB/s | 347 kB     00:04
    client: (4/123): dbus-tools-1.12.20-10.el9.x86_64.rpm    23 kB/s |  50 kB     00:02
    client: (5/123): gssproxy-0.8.4-7.el9.x86_64.rpm        225 kB/s | 108 kB     00:00
    client: (6/123): krb5-pkinit-1.21.1-10.el9_9.2.x86_64.r 171 kB/s |  61 kB     00:00
    client: (7/123): libev-4.33-6.el9.x86_64.rpm             33 kB/s |  51 kB     00:01
    client: (8/123): krb5-workstation-1.21.1-10.el9_9.2.x86 179 kB/s | 498 kB     00:02
    client: (9/123): libipa_hbac-2.9.9-3.el9.x86_64.rpm      15 kB/s |  32 kB     00:02
    client: (10/123): libkadm5-1.21.1-10.el9_9.2.x86_64.rpm  35 kB/s |  78 kB     00:02
    client: (11/123): libnfsidmap-2.5.4-45.el9.x86_64.rpm    20 kB/s |  60 kB     00:03
    client: (12/123): libsss_autofs-2.9.9-3.el9.x86_64.rpm   15 kB/s |  35 kB     00:02
    client: (13/123): libverto-libev-0.3.2-3.el9.x86_64.rpm  10 kB/s |  13 kB     00:01
    client: (14/123): libtirpc-1.3.3-9.el9.x86_64.rpm        52 kB/s |  93 kB     00:01
    client: (15/123): libwbclient-4.24.5-2.el9.x86_64.rpm    46 kB/s |  43 kB     00:00
    client: (16/123): protobuf-c-1.3.3-13.el9.x86_64.rpm     11 kB/s |  34 kB     00:03
    client: (17/123): nfs-utils-2.5.4-45.el9.x86_64.rpm      96 kB/s | 434 kB     00:04
    client: (18/123): python3-cffi-1.14.5-5.el9.x86_64.rpm   98 kB/s | 241 kB     00:02
    client: (19/123): python3-chardet-4.0.0-5.el9.noarch.rp  83 kB/s | 209 kB     00:02
    client: (20/123): python3-decorator-4.4.2-6.el9.0.1.noa  19 kB/s |  27 kB     00:01
    client: (21/123): python3-dns-2.6.1-3.el9.noarch.rpm     89 kB/s | 407 kB     00:04
    client: (22/123): python3-cryptography-36.0.1-5.el9_6.x 154 kB/s | 1.2 MB     00:07
    client: (23/123): python3-idna-2.10-8.el9_8.noarch.rpm   59 kB/s |  97 kB     00:01
    client: (24/123): python3-libipa_hbac-2.9.9-3.el9.x86_6  21 kB/s |  27 kB     00:01
    client: (25/123): python3-ply-3.11-14.el9.0.1.noarch.rp  55 kB/s | 103 kB     00:01
    client: (26/123): python3-pycparser-2.20-6.el9.noarch.r  28 kB/s | 124 kB     00:04
    client: (27/123): python3-pysocks-1.7.1-12.el9.0.1.noar 3.1 kB/s |  34 kB     00:10
    client: (28/123): python3-pyyaml-5.4.1-6.el9.x86_64.rpm  19 kB/s | 191 kB     00:10
    client: (29/123): python3-requests-2.25.1-10.el9_6.noar  39 kB/s | 115 kB     00:02
    client: (30/123): python3-setools-4.4.4-1.el9.x86_64.rp  95 kB/s | 551 kB     00:05
    client: (31/123): python3-setuptools-53.0.0-15.el9.noar 123 kB/s | 831 kB     00:06
    client: (32/123): python3-sss-2.9.9-3.el9.x86_64.rpm     19 kB/s |  28 kB     00:01
    client: (33/123): python3-sss-murmur-2.9.9-3.el9.x86_64  11 kB/s |  16 kB     00:01
    client: (34/123): python3-sssdconfig-2.9.9-3.el9.noarch  36 kB/s |  58 kB     00:01
    client: (35/123): python3-urllib3-1.26.5-8.el9_8.2.noar  60 kB/s | 193 kB     00:03
    client: (36/123): quota-4.09-4.el9.x86_64.rpm            59 kB/s | 188 kB     00:03
    client: (37/123): quota-nls-4.09-4.el9.noarch.rpm        41 kB/s |  76 kB     00:01
    client: (38/123): rpcbind-1.2.6-7.el9_8.1.x86_64.rpm    9.6 kB/s |  55 kB     00:05
    client: (39/123): samba-common-4.24.5-2.el9.noarch.rpm   17 kB/s | 180 kB     00:10
    client: (40/123): libicu-67.1-10.el9_6.x86_64.rpm       115 kB/s | 9.6 MB     01:25
    client: (41/123): samba-core-libs-4.24.5-2.el9.x86_64.r  18 kB/s | 483 kB     00:27
    client: (42/123): sssd-common-pac-2.9.9-3.el9.x86_64.rp  48 kB/s |  93 kB     00:01
    client: (43/123): sssd-dbus-2.9.9-3.el9.x86_64.rpm      8.4 kB/s | 132 kB     00:15
    client: (44/123): samba-ndr-libs-4.24.5-2.el9.x86_64.rp  28 kB/s | 1.2 MB     00:42
    client: (45/123): sssd-ipa-2.9.9-3.el9.x86_64.rpm        13 kB/s | 285 kB     00:21
    client: (46/123): sssd-krb5-2.9.9-3.el9.x86_64.rpm       10 kB/s |  69 kB     00:06
    client: (47/123): sssd-krb5-common-2.9.9-3.el9.x86_64.r  46 kB/s |  92 kB     00:01
    client: (48/123): sssd-nfs-idmap-2.9.9-3.el9.x86_64.rpm  46 kB/s |  36 kB     00:00
    client: (49/123): sssd-passkey-2.9.9-3.el9.x86_64.rpm    42 kB/s |  44 kB     00:01
    client: (50/123): samba-client-libs-4.24.5-2.el9.x86_64  37 kB/s | 3.1 MB     01:25
    client: (51/123): sssd-tools-2.9.9-3.el9.x86_64.rpm      93 kB/s | 160 kB     00:01
    client: (52/123): bind-license-9.16.50-12.el9_9.1.noarc  11 kB/s |  15 kB     00:01
    client: (53/123): augeas-libs-1.14.1-3.el9.x86_64.rpm   135 kB/s | 373 kB     00:02
    client: (54/123): bind-utils-9.16.50-12.el9_9.1.x86_64.  64 kB/s | 206 kB     00:03
    client: (55/123): certmonger-0.79.21-1.el9.x86_64.rpm   191 kB/s | 601 kB     00:03
    client: (56/123): fstrm-0.6.1-3.el9.x86_64.rpm           96 kB/s |  27 kB     00:00
    client: (57/123): bind-libs-9.16.50-12.el9_9.1.x86_64.r 177 kB/s | 1.3 MB     00:07
    client: (58/123): ipa-client-4.13.4-1.el9_9.2.x86_64.rp  75 kB/s | 135 kB     00:01
    client: (59/123): checkpolicy-3.6-1.el9.x86_64.rpm      121 kB/s | 352 kB     00:02
    client: (60/123): ipa-client-common-4.13.4-1.el9_9.2.no  98 kB/s |  46 kB     00:00
    client: (61/123): ipa-selinux-4.13.4-1.el9_9.2.noarch.r  58 kB/s |  41 kB     00:00
    client: (62/123): libjose-14-1.el9.x86_64.rpm            89 kB/s |  63 kB     00:00
    client: (63/123): libmaxminddb-1.5.2-4.el9.x86_64.rpm    49 kB/s |  32 kB     00:00
    client: (64/123): libuv-1.42.0-2.el9_4.x86_64.rpm       162 kB/s | 146 kB     00:00
    client: (65/123): nspr-4.39.0-5.el9_8.x86_64.rpm         76 kB/s | 134 kB     00:01
    client: (66/123): ipa-common-4.13.4-1.el9_9.2.noarch.rp 170 kB/s | 816 kB     00:04
    client: (67/123): nss-3.124.0-5.el9_8.x86_64.rpm        189 kB/s | 726 kB     00:03
    client: (68/123): nss-sysinit-3.124.0-5.el9_8.x86_64.rp  65 kB/s |  18 kB     00:00
    client: (69/123): nss-softokn-3.124.0-5.el9_8.x86_64.rp 121 kB/s | 411 kB     00:03
    client: (70/123): nss-softokn-freebl-3.124.0-5.el9_8.x8 144 kB/s | 381 kB     00:02
    client: (71/123): nss-util-3.124.0-5.el9_8.x86_64.rpm   121 kB/s |  90 kB     00:00
    client: (72/123): oddjob-mkhomedir-0.34.7-7.el9.x86_64.  56 kB/s |  26 kB     00:00
    client: (73/123): oddjob-0.34.7-7.el9.x86_64.rpm         80 kB/s |  63 kB     00:00
    client: (74/123): nss-tools-3.124.0-5.el9_8.x86_64.rpm  205 kB/s | 434 kB     00:02
    client: (75/123): policycoreutils-python-utils-3.6-9.el 136 kB/s |  70 kB     00:00
    client: (76/123): python3-argcomplete-1.12.0-5.el9.0.1. 167 kB/s |  70 kB     00:00
    client: (77/123): python3-augeas-0.5.0-25.el9.noarch.rp  83 kB/s |  27 kB     00:00
    client: (78/123): python3-audit-3.1.5-9.el9.x86_64.rpm  125 kB/s |  82 kB     00:00
    client: (79/123): python3-distro-1.5.0-7.el9.noarch.rpm  92 kB/s |  36 kB     00:00
    client: (80/123): python3-gssapi-1.6.9-5.el9.x86_64.rpm 180 kB/s | 457 kB     00:02
    client: (81/123): python3-ipaclient-4.13.4-1.el9_9.2.no 120 kB/s | 503 kB     00:04
    client: (82/123): python3-ipalib-4.13.4-1.el9_9.2.noarc 170 kB/s | 614 kB     00:03
    client: (83/123): python3-jinja2-2.11.3-8.el9_5.noarch. 113 kB/s | 228 kB     00:02
    client: (84/123): python3-jwcrypto-1.6.1-1.el9_9.noarch 124 kB/s | 108 kB     00:00
    client: (85/123): python3-libsemanage-3.6-5.el9_6.x86_6 133 kB/s |  78 kB     00:00
    client: (86/123): python3-ldap-3.4.7-1.el9.x86_64.rpm   156 kB/s | 215 kB     00:01
    client: (87/123): python3-markupsafe-1.1.1-12.el9.x86_6  93 kB/s |  32 kB     00:00
    client: (88/123): python3-netifaces-0.10.6-15.el9.x86_6 101 kB/s |  23 kB     00:00
    client: (89/123): python3-policycoreutils-3.6-9.el9.noa 168 kB/s | 2.0 MB     00:12
    client: (90/123): python3-netaddr-0.10.1-3.el9.noarch.r 116 kB/s | 1.5 MB     00:13
    client: (91/123): python3-pyasn1-0.6.4-1.el9_9.4.noarch 130 kB/s | 138 kB     00:01
    client: (92/123): python3-pytz-2021.1-5.el9.noarch.rpm   87 kB/s |  47 kB     00:00
    client: (93/123): python3-pyusb-1.0.2-13.el9.noarch.rpm 119 kB/s |  83 kB     00:00
    client: (94/123): python3-pyasn1-modules-0.6.4-1.el9_9. 123 kB/s | 249 kB     00:02
    client: (95/123): python3-yubico-1.3.3-7.el9.noarch.rpm  89 kB/s |  60 kB     00:00
    client: (96/123): python3-qrcode-8.0-2.el9.noarch.rpm    97 kB/s |  93 kB     00:00
    client: (97/123): sssd-idp-2.9.9-3.el9.x86_64.rpm        78 kB/s |  39 kB     00:00
    client: (98/123): audit-3.1.5-9.el9.x86_64.rpm          152 kB/s | 253 kB     00:01
    client: (99/123): audit-libs-3.1.5-9.el9.x86_64.rpm      92 kB/s | 121 kB     00:01
    client: (100/123): curl-7.76.1-44.el9_9.1.x86_64.rpm    225 kB/s | 294 kB     00:01
    client: (101/123): dbus-libs-1.12.20-10.el9.x86_64.rpm   93 kB/s | 151 kB     00:01
    client: (102/123): libcurl-7.76.1-44.el9_9.1.x86_64.rpm  82 kB/s | 286 kB     00:03
    client: (103/123): krb5-libs-1.21.1-10.el9_9.2.x86_64.r 190 kB/s | 759 kB     00:03
    client: (104/123): libldb-4.24.5-2.el9.x86_64.rpm       188 kB/s | 181 kB     00:00
    client: (105/123): libsss_certmap-2.9.9-3.el9.x86_64.rp  73 kB/s |  87 kB     00:01
    client: (106/123): libsss_idmap-2.9.9-3.el9.x86_64.rpm   90 kB/s |  38 kB     00:00
    client: (107/123): libsss_nss_idmap-2.9.9-3.el9.x86_64. 113 kB/s |  42 kB     00:00
    client: (108/123): libsss_sudo-2.9.9-3.el9.x86_64.rpm    71 kB/s |  32 kB     00:00
    client: (109/123): libtalloc-2.4.4-1.el9.x86_64.rpm      91 kB/s |  33 kB     00:00
    client: (110/123): libtdb-1.4.15-1.el9.x86_64.rpm       105 kB/s |  53 kB     00:00
    client: (111/123): python3-babel-2.9.1-2.el9.noarch.rpm 167 kB/s | 5.8 MB     00:35
    client: (112/123): openssh-9.9p1-17.el9_9.rocky.0.1.x86 179 kB/s | 423 kB     00:02
    client: (113/123): openssh-server-9.9p1-17.el9_9.rocky.  94 kB/s | 547 kB     00:05
    client: (114/123): openssh-clients-9.9p1-17.el9_9.rocky 107 kB/s | 771 kB     00:07
    client: (115/123): openssl-3.5.10-1.el9_9.x86_64.rpm    151 kB/s | 1.4 MB     00:09
    client: (116/123): openssl-fips-provider-3.5.10-1.el9_9 125 kB/s | 817 kB     00:06
    client: (117/123): policycoreutils-3.6-9.el9.x86_64.rpm 111 kB/s | 205 kB     00:01
    client: (118/123): sssd-client-2.9.9-3.el9.x86_64.rpm    70 kB/s | 152 kB     00:02
    client: (119/123): sssd-kcm-2.9.9-3.el9.x86_64.rpm       64 kB/s | 106 kB     00:01
    client: (120/123): openssl-libs-3.5.10-1.el9_9.x86_64.r 173 kB/s | 2.3 MB     00:13
    client: (121/123): sssd-common-2.9.9-3.el9.x86_64.rpm   141 kB/s | 1.6 MB     00:11
    client: (122/123): sudo-1.9.17p2-4.el9_9.3.x86_64.rpm   160 kB/s | 1.3 MB     00:08
    client: (123/123): openssl-devel-3.5.10-1.el9_9.x86_64. 218 kB/s | 3.5 MB     00:16
    client: --------------------------------------------------------------------------------
    client: Total                                           245 kB/s |  56 MB     03:56
    client: Running transaction check
    client: Transaction check succeeded.
    client: Running transaction test
    client: Transaction test succeeded.
    client: Running transaction
    client:   Preparing        :            1/1
    client:   Upgrading        : libtalloc-2.4.4-1.el9.x86_64          1/148
    client:   Upgrading        : libtdb-1.4.15-1.el9.x86_64          2/148
    client:   Upgrading        : libldb-4.24.5-2.el9.x86_64          3/148
    client:   Upgrading        : dbus-libs-1:1.12.20-10.el9.x86_64          4/148
    client:   Installing       : python3-setuptools-53.0.0-15.el9.noarch          5/148
    client:   Installing       : nspr-4.39.0-5.el9_8.x86_64          6/148
    client:   Installing       : nss-util-3.124.0-5.el9_8.x86_64          7/148
    client:   Upgrading        : audit-libs-3.1.5-9.el9.x86_64          8/148
    client:   Upgrading        : policycoreutils-3.6-9.el9.x86_64          9/148
    client:   Running scriptlet: policycoreutils-3.6-9.el9.x86_64          9/148
    client:   Upgrading        : libsss_idmap-2.9.9-3.el9.x86_64         10/148
    client:   Installing       : python3-pyasn1-0.6.4-1.el9_9.4.noarch         11/148
    client:   Running scriptlet: samba-common-4.24.5-2.el9.noarch         12/148
    client:   Installing       : samba-common-4.24.5-2.el9.noarch         12/148
    client:   Running scriptlet: samba-common-4.24.5-2.el9.noarch         12/148
    client:   Installing       : python3-pyasn1-modules-0.6.4-1.el9_9.4.noarch       13/148
    client:   Installing       : python3-ldap-3.4.7-1.el9.x86_64         14/148
    client:   Installing       : dbus-tools-1:1.12.20-10.el9.x86_64         15/148
    client:   Upgrading        : libsss_sudo-2.9.9-3.el9.x86_64         16/148
    client:   Installing       : python3-qrcode-8.0-2.el9.noarch         17/148
    client:   Installing       : python3-pyusb-1.0.2-13.el9.noarch         18/148
    client:   Installing       : ipa-client-common-4.13.4-1.el9_9.2.noarch         19/148
    client:   Installing       : augeas-libs-1.14.1-3.el9.x86_64         20/148
    client:   Installing       : python3-sssdconfig-2.9.9-3.el9.noarch         21/148
    client:   Installing       : python3-idna-2.10-8.el9_8.noarch         22/148
    client:   Installing       : python3-dns-2.6.1-3.el9.noarch         23/148
    client:   Installing       : protobuf-c-1.3.3-13.el9.x86_64         24/148
    client:   Installing       : libsss_autofs-2.9.9-3.el9.x86_64         25/148
    client:   Installing       : libipa_hbac-2.9.9-3.el9.x86_64         26/148
    client:   Installing       : python3-libipa_hbac-2.9.9-3.el9.x86_64         27/148
    client:   Installing       : python3-augeas-0.5.0-25.el9.noarch         28/148
    client:   Installing       : python3-yubico-1.3.3-7.el9.noarch         29/148
    client:   Installing       : python3-audit-3.1.5-9.el9.x86_64         30/148
    client:   Upgrading        : sudo-1.9.17p2-4.el9_9.3.x86_64         31/148
    client:   Running scriptlet: sudo-1.9.17p2-4.el9_9.3.x86_64         31/148
    client:   Installing       : nss-softokn-freebl-3.124.0-5.el9_8.x86_64         32/148
    client:   Installing       : nss-softokn-3.124.0-5.el9_8.x86_64         33/148
    client:   Installing       : nss-3.124.0-5.el9_8.x86_64         34/148
    client:   Running scriptlet: nss-3.124.0-5.el9_8.x86_64         34/148
    client:   Installing       : nss-sysinit-3.124.0-5.el9_8.x86_64         35/148
    client:   Installing       : nss-tools-3.124.0-5.el9_8.x86_64         36/148
    client:   Installing       : python3-setools-4.4.4-1.el9.x86_64         37/148
    client:   Installing       : python3-distro-1.5.0-7.el9.noarch         38/148
    client:   Installing       : python3-netaddr-0.10.1-3.el9.noarch         39/148
    client:   Installing       : oddjob-0.34.7-7.el9.x86_64         40/148
    client:   Running scriptlet: oddjob-0.34.7-7.el9.x86_64         40/148
    client:   Installing       : oddjob-mkhomedir-0.34.7-7.el9.x86_64         41/148
    client:   Running scriptlet: oddjob-mkhomedir-0.34.7-7.el9.x86_64         41/148
    client:   Upgrading        : openssl-libs-1:3.5.10-1.el9_9.x86_64         42/148
    client:   Upgrading        : openssl-fips-provider-1:3.5.10-1.el9_9.x86_64       43/148
    client:   Upgrading        : krb5-libs-1.21.1-10.el9_9.2.x86_64         44/148
    client:   Installing       : libtirpc-1.3.3-9.el9.x86_64         45/148
    client:   Upgrading        : libcurl-7.76.1-44.el9_9.1.x86_64         46/148
    client:   Installing       : libnfsidmap-1:2.5.4-45.el9.x86_64         47/148
    client:   Upgrading        : libsss_certmap-2.9.9-3.el9.x86_64         48/148
    client:   Installing       : cyrus-sasl-gssapi-2.1.27-22.el9_7.x86_64         49/148
    client:   Installing       : krb5-pkinit-1.21.1-10.el9_9.2.x86_64         50/148
    client:   Running scriptlet: openssh-9.9p1-17.el9_9.rocky.0.1.x86_64         51/148
    client:   Upgrading        : openssh-9.9p1-17.el9_9.rocky.0.1.x86_64         51/148
    client:   Installing       : sssd-nfs-idmap-2.9.9-3.el9.x86_64         52/148
    client:   Installing       : certmonger-0.79.21-1.el9.x86_64         53/148
    client:   Running scriptlet: certmonger-0.79.21-1.el9.x86_64         53/148
    client:   Upgrading        : curl-7.76.1-44.el9_9.1.x86_64         54/148
    client:   Installing       : autofs-1:5.1.7-68.el9.x86_64         55/148
    client:   Running scriptlet: autofs-1:5.1.7-68.el9.x86_64         55/148
    client:   Running scriptlet: rpcbind-1.2.6-7.el9_8.1.x86_64         56/148
    client:   Installing       : rpcbind-1.2.6-7.el9_8.1.x86_64         56/148
    client:   Running scriptlet: rpcbind-1.2.6-7.el9_8.1.x86_64         56/148
    client: Created symlink /etc/systemd/system/multi-user.target.wants/rpcbind.service → /usr/lib/systemd/system/rpcbind.service.
    client: Created symlink /etc/systemd/system/sockets.target.wants/rpcbind.socket → /usr/lib/systemd/system/rpcbind.socket.
    client:
    client:   Installing       : libkadm5-1.21.1-10.el9_9.2.x86_64         57/148
    client:   Installing       : krb5-workstation-1.21.1-10.el9_9.2.x86_64         58/148
    client:   Installing       : libjose-14-1.el9.x86_64         59/148
    client:   Upgrading        : libsss_nss_idmap-2.9.9-3.el9.x86_64         60/148
    client:   Upgrading        : sssd-client-2.9.9-3.el9.x86_64         61/148
    client:   Running scriptlet: sssd-client-2.9.9-3.el9.x86_64         61/148
    client:   Installing       : python3-pytz-2021.1-5.el9.noarch         62/148
    client:   Installing       : python3-babel-2.9.1-2.el9.noarch         63/148
    client:   Installing       : python3-netifaces-0.10.6-15.el9.x86_64         64/148
    client:   Installing       : python3-markupsafe-1.1.1-12.el9.x86_64         65/148
    client:   Installing       : python3-jinja2-2.11.3-8.el9_5.noarch         66/148
    client:   Installing       : python3-libsemanage-3.6-5.el9_6.x86_64         67/148
    client:   Installing       : python3-argcomplete-1.12.0-5.el9.0.1.noarch         68/148
    client:   Installing       : libuv-1:1.42.0-2.el9_4.x86_64         69/148
    client:   Installing       : libmaxminddb-1.5.2-4.el9.x86_64         70/148
    client:   Installing       : fstrm-0.6.1-3.el9.x86_64         71/148
    client:   Installing       : checkpolicy-3.6-1.el9.x86_64         72/148
    client:   Installing       : python3-policycoreutils-3.6-9.el9.noarch         73/148
    client:   Installing       : policycoreutils-python-utils-3.6-9.el9.noarch       74/148
    client:   Running scriptlet: ipa-selinux-4.13.4-1.el9_9.2.noarch         75/148
    client:   Installing       : ipa-selinux-4.13.4-1.el9_9.2.noarch         75/148
    client:   Running scriptlet: ipa-selinux-4.13.4-1.el9_9.2.noarch         75/148
    client:   Installing       : ipa-common-4.13.4-1.el9_9.2.noarch         76/148
    client:   Installing       : bind-license-32:9.16.50-12.el9_9.1.noarch         77/148
    client:   Installing       : bind-libs-32:9.16.50-12.el9_9.1.x86_64         78/148
    client:   Installing       : bind-utils-32:9.16.50-12.el9_9.1.x86_64         79/148
    client:   Installing       : quota-nls-1:4.09-4.el9.noarch         80/148
    client:   Installing       : quota-1:4.09-4.el9.x86_64         81/148
    client:   Installing       : python3-sss-murmur-2.9.9-3.el9.x86_64         82/148
    client:   Installing       : python3-pyyaml-5.4.1-6.el9.x86_64         83/148
    client:   Installing       : python3-pysocks-1.7.1-12.el9.0.1.noarch         84/148
    client:   Installing       : python3-urllib3-1.26.5-8.el9_8.2.noarch         85/148
    client:   Installing       : python3-ply-3.11-14.el9.0.1.noarch         86/148
    client:   Installing       : python3-pycparser-2.20-6.el9.noarch         87/148
    client:   Installing       : python3-cffi-1.14.5-5.el9.x86_64         88/148
    client:   Installing       : python3-cryptography-36.0.1-5.el9_6.x86_64         89/148
    client:   Installing       : python3-jwcrypto-1.6.1-1.el9_9.noarch         90/148
    client:   Installing       : python3-decorator-4.4.2-6.el9.0.1.noarch         91/148
    client:   Installing       : python3-gssapi-1.6.9-5.el9.x86_64         92/148
    client:   Installing       : python3-chardet-4.0.0-5.el9.noarch         93/148
    client:   Installing       : python3-requests-2.25.1-10.el9_6.noarch         94/148
    client:   Installing       : python3-ipalib-4.13.4-1.el9_9.2.noarch         95/148
    client:   Installing       : python3-ipaclient-4.13.4-1.el9_9.2.noarch         96/148
    client:   Running scriptlet: libwbclient-4.24.5-2.el9.x86_64         97/148
    client:   Installing       : libwbclient-4.24.5-2.el9.x86_64         97/148
    client:   Installing       : libicu-67.1-10.el9_6.x86_64         98/148
    client:   Installing       : samba-core-libs-4.24.5-2.el9.x86_64         99/148
    client:   Installing       : samba-ndr-libs-4.24.5-2.el9.x86_64        100/148
    client:   Running scriptlet: sssd-common-2.9.9-3.el9.x86_64        101/148
    client:   Upgrading        : sssd-common-2.9.9-3.el9.x86_64        101/148
    client:   Running scriptlet: sssd-common-2.9.9-3.el9.x86_64        101/148
    client:   Installing       : sssd-krb5-common-2.9.9-3.el9.x86_64        102/148
    client:   Installing       : sssd-krb5-2.9.9-3.el9.x86_64        103/148
    client:   Installing       : python3-sss-2.9.9-3.el9.x86_64        104/148
    client:   Installing       : sssd-common-pac-2.9.9-3.el9.x86_64        105/148
    client:   Installing       : sssd-dbus-2.9.9-3.el9.x86_64        106/148
    client:   Running scriptlet: sssd-dbus-2.9.9-3.el9.x86_64        106/148
    client:   Installing       : sssd-tools-2.9.9-3.el9.x86_64        107/148
    client:   Installing       : sssd-passkey-2.9.9-3.el9.x86_64        108/148
    client:   Installing       : sssd-idp-2.9.9-3.el9.x86_64        109/148
    client:   Installing       : samba-client-libs-4.24.5-2.el9.x86_64        110/148
    client:   Installing       : sssd-ipa-2.9.9-3.el9.x86_64        111/148
    client:   Installing       : libev-4.33-6.el9.x86_64        112/148
    client:   Installing       : libverto-libev-0.3.2-3.el9.x86_64        113/148
    client:   Installing       : gssproxy-0.8.4-7.el9.x86_64        114/148
    client:   Running scriptlet: gssproxy-0.8.4-7.el9.x86_64        114/148
    client:   Running scriptlet: nfs-utils-1:2.5.4-45.el9.x86_64        115/148
    client:   Installing       : nfs-utils-1:2.5.4-45.el9.x86_64        115/148
    client:   Running scriptlet: nfs-utils-1:2.5.4-45.el9.x86_64        115/148
    client:   Running scriptlet: chrony-4.8-1.el9.x86_64        116/148
    client:   Installing       : chrony-4.8-1.el9.x86_64        116/148
    client:   Running scriptlet: chrony-4.8-1.el9.x86_64        116/148
    client: Created symlink /etc/systemd/system/multi-user.target.wants/chronyd.service → /usr/lib/systemd/system/chronyd.service.
    client:
    client:   Installing       : ipa-client-4.13.4-1.el9_9.2.x86_64        117/148
    client:   Running scriptlet: ipa-client-4.13.4-1.el9_9.2.x86_64        117/148
    client:   Upgrading        : sssd-kcm-2.9.9-3.el9.x86_64        118/148
    client:   Running scriptlet: sssd-kcm-2.9.9-3.el9.x86_64        118/148
    client:   Upgrading        : openssh-clients-9.9p1-17.el9_9.rocky.0.1.x86_64    119/148
    client:   Running scriptlet: openssh-clients-9.9p1-17.el9_9.rocky.0.1.x86_64    119/148
    client:   Running scriptlet: openssh-server-9.9p1-17.el9_9.rocky.0.1.x86_64     120/148
    client:   Upgrading        : openssh-server-9.9p1-17.el9_9.rocky.0.1.x86_64     120/148
    client:   Running scriptlet: openssh-server-9.9p1-17.el9_9.rocky.0.1.x86_64     120/148
    client:   Upgrading        : audit-3.1.5-9.el9.x86_64        121/148
    client:   Running scriptlet: audit-3.1.5-9.el9.x86_64        121/148
    client: Warning: The unit file, source configuration file or drop-ins of auditd.service changed on disk. Run 'systemctl daemon-reload' to reload units.
    client:
    client:   Upgrading        : openssl-1:3.5.10-1.el9_9.x86_64        122/148
    client:   Upgrading        : openssl-devel-1:3.5.10-1.el9_9.x86_64        123/148
    client:   Running scriptlet: sssd-kcm-2.9.8-4.el9_8.1.x86_64        124/148
    client:   Cleanup          : sssd-kcm-2.9.8-4.el9_8.1.x86_64        124/148
    client:   Running scriptlet: sssd-kcm-2.9.8-4.el9_8.1.x86_64        124/148
    client:   Running scriptlet: sssd-common-2.9.8-4.el9_8.1.x86_64        125/148
    client:   Cleanup          : sssd-common-2.9.8-4.el9_8.1.x86_64        125/148
    client:   Running scriptlet: sssd-common-2.9.8-4.el9_8.1.x86_64        125/148
    client:   Cleanup          : openssl-1:3.5.8-1.el9_8.x86_64        126/148
    client:   Running scriptlet: sssd-client-2.9.8-4.el9_8.1.x86_64        127/148
    client:   Cleanup          : sssd-client-2.9.8-4.el9_8.1.x86_64        127/148
    client:   Running scriptlet: openssh-server-9.9p1-9.el9_8.rocky.0.1.x86_64      128/148
    client:   Cleanup          : openssh-server-9.9p1-9.el9_8.rocky.0.1.x86_64      128/148
    client:   Running scriptlet: openssh-server-9.9p1-9.el9_8.rocky.0.1.x86_64      128/148
    client:   Cleanup          : libldb-4.23.5-11.el9_8.x86_64        129/148
    client:   Running scriptlet: audit-3.1.5-8.el9.x86_64        130/148
    client:   Cleanup          : audit-3.1.5-8.el9.x86_64        130/148
    client:   Running scriptlet: openssh-clients-9.9p1-9.el9_8.rocky.0.1.x86_64     131/148
    client:   Cleanup          : openssh-clients-9.9p1-9.el9_8.rocky.0.1.x86_64     131/148
    client:   Cleanup          : openssl-devel-1:3.5.8-1.el9_8.x86_64        132/148
    client:   Cleanup          : libsss_certmap-2.9.8-4.el9_8.1.x86_64        133/148
    client:   Cleanup          : openssh-9.9p1-9.el9_8.rocky.0.1.x86_64        134/148
    client:   Cleanup          : curl-7.76.1-40.el9_8.5.x86_64        135/148
    client:   Cleanup          : libcurl-7.76.1-40.el9_8.5.x86_64        136/148
    client:   Cleanup          : krb5-libs-1.21.1-10.el9_8.x86_64        137/148
    client:   Cleanup          : sudo-1.9.17p2-3.el9_8.x86_64        138/148
    client:   Running scriptlet: policycoreutils-3.6-5.el9.x86_64        139/148
    client:   Cleanup          : policycoreutils-3.6-5.el9.x86_64        139/148
    client:   Cleanup          : openssl-fips-provider-1:3.5.8-1.el9_8.x86_64       140/148
    client:   Cleanup          : openssl-libs-1:3.5.8-1.el9_8.x86_64        141/148
    client:   Cleanup          : audit-libs-3.1.5-8.el9.x86_64        142/148
    client:   Cleanup          : libtalloc-2.4.3-1.el9.x86_64        143/148
    client:   Cleanup          : libtdb-1.4.14-1.el9.x86_64        144/148
    client:   Cleanup          : libsss_idmap-2.9.8-4.el9_8.1.x86_64        145/148
    client:   Cleanup          : libsss_nss_idmap-2.9.8-4.el9_8.1.x86_64        146/148
    client:   Cleanup          : libsss_sudo-2.9.8-4.el9_8.1.x86_64        147/148
    client:   Cleanup          : dbus-libs-1:1.12.20-8.el9.x86_64        148/148
    client:   Running scriptlet: nss-3.124.0-5.el9_8.x86_64        148/148
    client:   Running scriptlet: ipa-selinux-4.13.4-1.el9_9.2.noarch        148/148
    client:   Running scriptlet: sssd-common-2.9.9-3.el9.x86_64        148/148
    client:   Running scriptlet: dbus-libs-1:1.12.20-8.el9.x86_64        148/148
    client:   Verifying        : autofs-1:5.1.7-68.el9.x86_64          1/148
    client:   Verifying        : chrony-4.8-1.el9.x86_64          2/148
    client:   Verifying        : cyrus-sasl-gssapi-2.1.27-22.el9_7.x86_64          3/148
    client:   Verifying        : dbus-tools-1:1.12.20-10.el9.x86_64          4/148
    client:   Verifying        : gssproxy-0.8.4-7.el9.x86_64          5/148
    client:   Verifying        : krb5-pkinit-1.21.1-10.el9_9.2.x86_64          6/148
    client:   Verifying        : krb5-workstation-1.21.1-10.el9_9.2.x86_64          7/148
    client:   Verifying        : libev-4.33-6.el9.x86_64          8/148
    client:   Verifying        : libicu-67.1-10.el9_6.x86_64          9/148
    client:   Verifying        : libipa_hbac-2.9.9-3.el9.x86_64         10/148
    client:   Verifying        : libkadm5-1.21.1-10.el9_9.2.x86_64         11/148
    client:   Verifying        : libnfsidmap-1:2.5.4-45.el9.x86_64         12/148
    client:   Verifying        : libsss_autofs-2.9.9-3.el9.x86_64         13/148
    client:   Verifying        : libtirpc-1.3.3-9.el9.x86_64         14/148
    client:   Verifying        : libverto-libev-0.3.2-3.el9.x86_64         15/148
    client:   Verifying        : libwbclient-4.24.5-2.el9.x86_64         16/148
    client:   Verifying        : nfs-utils-1:2.5.4-45.el9.x86_64         17/148
    client:   Verifying        : protobuf-c-1.3.3-13.el9.x86_64         18/148
    client:   Verifying        : python3-cffi-1.14.5-5.el9.x86_64         19/148
    client:   Verifying        : python3-chardet-4.0.0-5.el9.noarch         20/148
    client:   Verifying        : python3-cryptography-36.0.1-5.el9_6.x86_64         21/148
    client:   Verifying        : python3-decorator-4.4.2-6.el9.0.1.noarch         22/148
    client:   Verifying        : python3-dns-2.6.1-3.el9.noarch         23/148
    client:   Verifying        : python3-idna-2.10-8.el9_8.noarch         24/148
    client:   Verifying        : python3-libipa_hbac-2.9.9-3.el9.x86_64         25/148
    client:   Verifying        : python3-ply-3.11-14.el9.0.1.noarch         26/148
    client:   Verifying        : python3-pycparser-2.20-6.el9.noarch         27/148
    client:   Verifying        : python3-pysocks-1.7.1-12.el9.0.1.noarch         28/148
    client:   Verifying        : python3-pyyaml-5.4.1-6.el9.x86_64         29/148
    client:   Verifying        : python3-requests-2.25.1-10.el9_6.noarch         30/148
    client:   Verifying        : python3-setools-4.4.4-1.el9.x86_64         31/148
    client:   Verifying        : python3-setuptools-53.0.0-15.el9.noarch         32/148
    client:   Verifying        : python3-sss-2.9.9-3.el9.x86_64         33/148
    client:   Verifying        : python3-sss-murmur-2.9.9-3.el9.x86_64         34/148
    client:   Verifying        : python3-sssdconfig-2.9.9-3.el9.noarch         35/148
    client:   Verifying        : python3-urllib3-1.26.5-8.el9_8.2.noarch         36/148
    client:   Verifying        : quota-1:4.09-4.el9.x86_64         37/148
    client:   Verifying        : quota-nls-1:4.09-4.el9.noarch         38/148
    client:   Verifying        : rpcbind-1.2.6-7.el9_8.1.x86_64         39/148
    client:   Verifying        : samba-client-libs-4.24.5-2.el9.x86_64         40/148
    client:   Verifying        : samba-common-4.24.5-2.el9.noarch         41/148
    client:   Verifying        : samba-core-libs-4.24.5-2.el9.x86_64         42/148
    client:   Verifying        : samba-ndr-libs-4.24.5-2.el9.x86_64         43/148
    client:   Verifying        : sssd-common-pac-2.9.9-3.el9.x86_64         44/148
    client:   Verifying        : sssd-dbus-2.9.9-3.el9.x86_64         45/148
    client:   Verifying        : sssd-ipa-2.9.9-3.el9.x86_64         46/148
    client:   Verifying        : sssd-krb5-2.9.9-3.el9.x86_64         47/148
    client:   Verifying        : sssd-krb5-common-2.9.9-3.el9.x86_64         48/148
    client:   Verifying        : sssd-nfs-idmap-2.9.9-3.el9.x86_64         49/148
    client:   Verifying        : sssd-passkey-2.9.9-3.el9.x86_64         50/148
    client:   Verifying        : sssd-tools-2.9.9-3.el9.x86_64         51/148
    client:   Verifying        : augeas-libs-1.14.1-3.el9.x86_64         52/148
    client:   Verifying        : bind-libs-32:9.16.50-12.el9_9.1.x86_64         53/148
    client:   Verifying        : bind-license-32:9.16.50-12.el9_9.1.noarch         54/148
    client:   Verifying        : bind-utils-32:9.16.50-12.el9_9.1.x86_64         55/148
    client:   Verifying        : certmonger-0.79.21-1.el9.x86_64         56/148
    client:   Verifying        : checkpolicy-3.6-1.el9.x86_64         57/148
    client:   Verifying        : fstrm-0.6.1-3.el9.x86_64         58/148
    client:   Verifying        : ipa-client-4.13.4-1.el9_9.2.x86_64         59/148
    client:   Verifying        : ipa-client-common-4.13.4-1.el9_9.2.noarch         60/148
    client:   Verifying        : ipa-common-4.13.4-1.el9_9.2.noarch         61/148
    client:   Verifying        : ipa-selinux-4.13.4-1.el9_9.2.noarch         62/148
    client:   Verifying        : libjose-14-1.el9.x86_64         63/148
    client:   Verifying        : libmaxminddb-1.5.2-4.el9.x86_64         64/148
    client:   Verifying        : libuv-1:1.42.0-2.el9_4.x86_64         65/148
    client:   Verifying        : nspr-4.39.0-5.el9_8.x86_64         66/148
    client:   Verifying        : nss-3.124.0-5.el9_8.x86_64         67/148
    client:   Verifying        : nss-softokn-3.124.0-5.el9_8.x86_64         68/148
    client:   Verifying        : nss-softokn-freebl-3.124.0-5.el9_8.x86_64         69/148
    client:   Verifying        : nss-sysinit-3.124.0-5.el9_8.x86_64         70/148
    client:   Verifying        : nss-tools-3.124.0-5.el9_8.x86_64         71/148
    client:   Verifying        : nss-util-3.124.0-5.el9_8.x86_64         72/148
    client:   Verifying        : oddjob-0.34.7-7.el9.x86_64         73/148
    client:   Verifying        : oddjob-mkhomedir-0.34.7-7.el9.x86_64         74/148
    client:   Verifying        : policycoreutils-python-utils-3.6-9.el9.noarch       75/148
    client:   Verifying        : python3-argcomplete-1.12.0-5.el9.0.1.noarch         76/148
    client:   Verifying        : python3-audit-3.1.5-9.el9.x86_64         77/148
    client:   Verifying        : python3-augeas-0.5.0-25.el9.noarch         78/148
    client:   Verifying        : python3-babel-2.9.1-2.el9.noarch         79/148
    client:   Verifying        : python3-distro-1.5.0-7.el9.noarch         80/148
    client:   Verifying        : python3-gssapi-1.6.9-5.el9.x86_64         81/148
    client:   Verifying        : python3-ipaclient-4.13.4-1.el9_9.2.noarch         82/148
    client:   Verifying        : python3-ipalib-4.13.4-1.el9_9.2.noarch         83/148
    client:   Verifying        : python3-jinja2-2.11.3-8.el9_5.noarch         84/148
    client:   Verifying        : python3-jwcrypto-1.6.1-1.el9_9.noarch         85/148
    client:   Verifying        : python3-ldap-3.4.7-1.el9.x86_64         86/148
    client:   Verifying        : python3-libsemanage-3.6-5.el9_6.x86_64         87/148
    client:   Verifying        : python3-markupsafe-1.1.1-12.el9.x86_64         88/148
    client:   Verifying        : python3-netaddr-0.10.1-3.el9.noarch         89/148
    client:   Verifying        : python3-netifaces-0.10.6-15.el9.x86_64         90/148
    client:   Verifying        : python3-policycoreutils-3.6-9.el9.noarch         91/148
    client:   Verifying        : python3-pyasn1-0.6.4-1.el9_9.4.noarch         92/148
    client:   Verifying        : python3-pyasn1-modules-0.6.4-1.el9_9.4.noarch       93/148
    client:   Verifying        : python3-pytz-2021.1-5.el9.noarch         94/148
    client:   Verifying        : python3-pyusb-1.0.2-13.el9.noarch         95/148
    client:   Verifying        : python3-qrcode-8.0-2.el9.noarch         96/148
    client:   Verifying        : python3-yubico-1.3.3-7.el9.noarch         97/148
    client:   Verifying        : sssd-idp-2.9.9-3.el9.x86_64         98/148
    client:   Verifying        : audit-3.1.5-9.el9.x86_64         99/148
    client:   Verifying        : audit-3.1.5-8.el9.x86_64        100/148
    client:   Verifying        : audit-libs-3.1.5-9.el9.x86_64        101/148
    client:   Verifying        : audit-libs-3.1.5-8.el9.x86_64        102/148
    client:   Verifying        : curl-7.76.1-44.el9_9.1.x86_64        103/148
    client:   Verifying        : curl-7.76.1-40.el9_8.5.x86_64        104/148
    client:   Verifying        : dbus-libs-1:1.12.20-10.el9.x86_64        105/148
    client:   Verifying        : dbus-libs-1:1.12.20-8.el9.x86_64        106/148
    client:   Verifying        : krb5-libs-1.21.1-10.el9_9.2.x86_64        107/148
    client:   Verifying        : krb5-libs-1.21.1-10.el9_8.x86_64        108/148
    client:   Verifying        : libcurl-7.76.1-44.el9_9.1.x86_64        109/148
    client:   Verifying        : libcurl-7.76.1-40.el9_8.5.x86_64        110/148
    client:   Verifying        : libldb-4.24.5-2.el9.x86_64        111/148
    client:   Verifying        : libldb-4.23.5-11.el9_8.x86_64        112/148
    client:   Verifying        : libsss_certmap-2.9.9-3.el9.x86_64        113/148
    client:   Verifying        : libsss_certmap-2.9.8-4.el9_8.1.x86_64        114/148
    client:   Verifying        : libsss_idmap-2.9.9-3.el9.x86_64        115/148
    client:   Verifying        : libsss_idmap-2.9.8-4.el9_8.1.x86_64        116/148
    client:   Verifying        : libsss_nss_idmap-2.9.9-3.el9.x86_64        117/148
    client:   Verifying        : libsss_nss_idmap-2.9.8-4.el9_8.1.x86_64        118/148
    client:   Verifying        : libsss_sudo-2.9.9-3.el9.x86_64        119/148
    client:   Verifying        : libsss_sudo-2.9.8-4.el9_8.1.x86_64        120/148
    client:   Verifying        : libtalloc-2.4.4-1.el9.x86_64        121/148
    client:   Verifying        : libtalloc-2.4.3-1.el9.x86_64        122/148
    client:   Verifying        : libtdb-1.4.15-1.el9.x86_64        123/148
    client:   Verifying        : libtdb-1.4.14-1.el9.x86_64        124/148
    client:   Verifying        : openssh-9.9p1-17.el9_9.rocky.0.1.x86_64        125/148
    client:   Verifying        : openssh-9.9p1-9.el9_8.rocky.0.1.x86_64        126/148
    client:   Verifying        : openssh-clients-9.9p1-17.el9_9.rocky.0.1.x86_64    127/148
    client:   Verifying        : openssh-clients-9.9p1-9.el9_8.rocky.0.1.x86_64     128/148
    client:   Verifying        : openssh-server-9.9p1-17.el9_9.rocky.0.1.x86_64     129/148
    client:   Verifying        : openssh-server-9.9p1-9.el9_8.rocky.0.1.x86_64      130/148
    client:   Verifying        : openssl-1:3.5.10-1.el9_9.x86_64        131/148
    client:   Verifying        : openssl-1:3.5.8-1.el9_8.x86_64        132/148
    client:   Verifying        : openssl-fips-provider-1:3.5.10-1.el9_9.x86_64      133/148
    client:   Verifying        : openssl-fips-provider-1:3.5.8-1.el9_8.x86_64       134/148
    client:   Verifying        : openssl-libs-1:3.5.10-1.el9_9.x86_64        135/148
    client:   Verifying        : openssl-libs-1:3.5.8-1.el9_8.x86_64        136/148
    client:   Verifying        : policycoreutils-3.6-9.el9.x86_64        137/148
    client:   Verifying        : policycoreutils-3.6-5.el9.x86_64        138/148
    client:   Verifying        : sssd-client-2.9.9-3.el9.x86_64        139/148
    client:   Verifying        : sssd-client-2.9.8-4.el9_8.1.x86_64        140/148
    client:   Verifying        : sssd-common-2.9.9-3.el9.x86_64        141/148
    client:   Verifying        : sssd-common-2.9.8-4.el9_8.1.x86_64        142/148
    client:   Verifying        : sssd-kcm-2.9.9-3.el9.x86_64        143/148
    client:   Verifying        : sssd-kcm-2.9.8-4.el9_8.1.x86_64        144/148
    client:   Verifying        : sudo-1.9.17p2-4.el9_9.3.x86_64        145/148
    client:   Verifying        : sudo-1.9.17p2-3.el9_8.x86_64        146/148
    client:   Verifying        : openssl-devel-1:3.5.10-1.el9_9.x86_64        147/148
    client:   Verifying        : openssl-devel-1:3.5.8-1.el9_8.x86_64        148/148
    client:
    client: Upgraded:
    client:   audit-3.1.5-9.el9.x86_64
    client:   audit-libs-3.1.5-9.el9.x86_64
    client:   curl-7.76.1-44.el9_9.1.x86_64
    client:   dbus-libs-1:1.12.20-10.el9.x86_64
    client:   krb5-libs-1.21.1-10.el9_9.2.x86_64
    client:   libcurl-7.76.1-44.el9_9.1.x86_64
    client:   libldb-4.24.5-2.el9.x86_64
    client:   libsss_certmap-2.9.9-3.el9.x86_64
    client:   libsss_idmap-2.9.9-3.el9.x86_64
    client:   libsss_nss_idmap-2.9.9-3.el9.x86_64
    client:   libsss_sudo-2.9.9-3.el9.x86_64
    client:   libtalloc-2.4.4-1.el9.x86_64
    client:   libtdb-1.4.15-1.el9.x86_64
    client:   openssh-9.9p1-17.el9_9.rocky.0.1.x86_64
    client:   openssh-clients-9.9p1-17.el9_9.rocky.0.1.x86_64
    client:   openssh-server-9.9p1-17.el9_9.rocky.0.1.x86_64
    client:   openssl-1:3.5.10-1.el9_9.x86_64
    client:   openssl-devel-1:3.5.10-1.el9_9.x86_64
    client:   openssl-fips-provider-1:3.5.10-1.el9_9.x86_64
    client:   openssl-libs-1:3.5.10-1.el9_9.x86_64
    client:   policycoreutils-3.6-9.el9.x86_64
    client:   sssd-client-2.9.9-3.el9.x86_64
    client:   sssd-common-2.9.9-3.el9.x86_64
    client:   sssd-kcm-2.9.9-3.el9.x86_64
    client:   sudo-1.9.17p2-4.el9_9.3.x86_64
    client: Installed:
    client:   augeas-libs-1.14.1-3.el9.x86_64
    client:   autofs-1:5.1.7-68.el9.x86_64
    client:   bind-libs-32:9.16.50-12.el9_9.1.x86_64
    client:   bind-license-32:9.16.50-12.el9_9.1.noarch
    client:   bind-utils-32:9.16.50-12.el9_9.1.x86_64
    client:   certmonger-0.79.21-1.el9.x86_64
    client:   checkpolicy-3.6-1.el9.x86_64
    client:   chrony-4.8-1.el9.x86_64
    client:   cyrus-sasl-gssapi-2.1.27-22.el9_7.x86_64
    client:   dbus-tools-1:1.12.20-10.el9.x86_64
    client:   fstrm-0.6.1-3.el9.x86_64
    client:   gssproxy-0.8.4-7.el9.x86_64
    client:   ipa-client-4.13.4-1.el9_9.2.x86_64
    client:   ipa-client-common-4.13.4-1.el9_9.2.noarch
    client:   ipa-common-4.13.4-1.el9_9.2.noarch
    client:   ipa-selinux-4.13.4-1.el9_9.2.noarch
    client:   krb5-pkinit-1.21.1-10.el9_9.2.x86_64
    client:   krb5-workstation-1.21.1-10.el9_9.2.x86_64
    client:   libev-4.33-6.el9.x86_64
    client:   libicu-67.1-10.el9_6.x86_64
    client:   libipa_hbac-2.9.9-3.el9.x86_64
    client:   libjose-14-1.el9.x86_64
    client:   libkadm5-1.21.1-10.el9_9.2.x86_64
    client:   libmaxminddb-1.5.2-4.el9.x86_64
    client:   libnfsidmap-1:2.5.4-45.el9.x86_64
    client:   libsss_autofs-2.9.9-3.el9.x86_64
    client:   libtirpc-1.3.3-9.el9.x86_64
    client:   libuv-1:1.42.0-2.el9_4.x86_64
    client:   libverto-libev-0.3.2-3.el9.x86_64
    client:   libwbclient-4.24.5-2.el9.x86_64
    client:   nfs-utils-1:2.5.4-45.el9.x86_64
    client:   nspr-4.39.0-5.el9_8.x86_64
    client:   nss-3.124.0-5.el9_8.x86_64
    client:   nss-softokn-3.124.0-5.el9_8.x86_64
    client:   nss-softokn-freebl-3.124.0-5.el9_8.x86_64
    client:   nss-sysinit-3.124.0-5.el9_8.x86_64
    client:   nss-tools-3.124.0-5.el9_8.x86_64
    client:   nss-util-3.124.0-5.el9_8.x86_64
    client:   oddjob-0.34.7-7.el9.x86_64
    client:   oddjob-mkhomedir-0.34.7-7.el9.x86_64
    client:   policycoreutils-python-utils-3.6-9.el9.noarch
    client:   protobuf-c-1.3.3-13.el9.x86_64
    client:   python3-argcomplete-1.12.0-5.el9.0.1.noarch
    client:   python3-audit-3.1.5-9.el9.x86_64
    client:   python3-augeas-0.5.0-25.el9.noarch
    client:   python3-babel-2.9.1-2.el9.noarch
    client:   python3-cffi-1.14.5-5.el9.x86_64
    client:   python3-chardet-4.0.0-5.el9.noarch
    client:   python3-cryptography-36.0.1-5.el9_6.x86_64
    client:   python3-decorator-4.4.2-6.el9.0.1.noarch
    client:   python3-distro-1.5.0-7.el9.noarch
    client:   python3-dns-2.6.1-3.el9.noarch
    client:   python3-gssapi-1.6.9-5.el9.x86_64
    client:   python3-idna-2.10-8.el9_8.noarch
    client:   python3-ipaclient-4.13.4-1.el9_9.2.noarch
    client:   python3-ipalib-4.13.4-1.el9_9.2.noarch
    client:   python3-jinja2-2.11.3-8.el9_5.noarch
    client:   python3-jwcrypto-1.6.1-1.el9_9.noarch
    client:   python3-ldap-3.4.7-1.el9.x86_64
    client:   python3-libipa_hbac-2.9.9-3.el9.x86_64
    client:   python3-libsemanage-3.6-5.el9_6.x86_64
    client:   python3-markupsafe-1.1.1-12.el9.x86_64
    client:   python3-netaddr-0.10.1-3.el9.noarch
    client:   python3-netifaces-0.10.6-15.el9.x86_64
    client:   python3-ply-3.11-14.el9.0.1.noarch
    client:   python3-policycoreutils-3.6-9.el9.noarch
    client:   python3-pyasn1-0.6.4-1.el9_9.4.noarch
    client:   python3-pyasn1-modules-0.6.4-1.el9_9.4.noarch
    client:   python3-pycparser-2.20-6.el9.noarch
    client:   python3-pysocks-1.7.1-12.el9.0.1.noarch
    client:   python3-pytz-2021.1-5.el9.noarch
    client:   python3-pyusb-1.0.2-13.el9.noarch
    client:   python3-pyyaml-5.4.1-6.el9.x86_64
    client:   python3-qrcode-8.0-2.el9.noarch
    client:   python3-requests-2.25.1-10.el9_6.noarch
    client:   python3-setools-4.4.4-1.el9.x86_64
    client:   python3-setuptools-53.0.0-15.el9.noarch
    client:   python3-sss-2.9.9-3.el9.x86_64
    client:   python3-sss-murmur-2.9.9-3.el9.x86_64
    client:   python3-sssdconfig-2.9.9-3.el9.noarch
    client:   python3-urllib3-1.26.5-8.el9_8.2.noarch
    client:   python3-yubico-1.3.3-7.el9.noarch
    client:   quota-1:4.09-4.el9.x86_64
    client:   quota-nls-1:4.09-4.el9.noarch
    client:   rpcbind-1.2.6-7.el9_8.1.x86_64
    client:   samba-client-libs-4.24.5-2.el9.x86_64
    client:   samba-common-4.24.5-2.el9.noarch
    client:   samba-core-libs-4.24.5-2.el9.x86_64
    client:   samba-ndr-libs-4.24.5-2.el9.x86_64
    client:   sssd-common-pac-2.9.9-3.el9.x86_64
    client:   sssd-dbus-2.9.9-3.el9.x86_64
    client:   sssd-idp-2.9.9-3.el9.x86_64
    client:   sssd-ipa-2.9.9-3.el9.x86_64
    client:   sssd-krb5-2.9.9-3.el9.x86_64
    client:   sssd-krb5-common-2.9.9-3.el9.x86_64
    client:   sssd-nfs-idmap-2.9.9-3.el9.x86_64
    client:   sssd-passkey-2.9.9-3.el9.x86_64
    client:   sssd-tools-2.9.9-3.el9.x86_64
    client:
    client: Complete!
    client: Created symlink /etc/systemd/system/multi-user.target.wants/oddjobd.service → /usr/lib/systemd/system/oddjobd.service.
    client: Required packages and base services are ready.
    client: SSH password authentication enabled for the isolated PoC.
    client: Checking FreeIPA server name resolution...
    client: ipa.poc.test resolves to 192.168.56.10.
    client: Waiting for the FreeIPA HTTPS service...
    client: FreeIPA HTTPS service is responding.
    client: Testing important FreeIPA ports...
    client: TCP port 53: reachable
    client: TCP port 80: reachable
    client: TCP port 88: reachable
    client: TCP port 389: reachable
    client: TCP port 443: reachable
    client: Enrolling client.poc.test with ipa.poc.test...
    client: Client hostname: client.poc.test
    client: Realm: POC.TEST
    client: DNS Domain: poc.test
    client: IPA Server: ipa.poc.test
    client: BaseDN: dc=poc,dc=test
    client: Skipping chrony configuration
    client: Successfully retrieved CA cert
    client:     Subject:     CN=Certificate Authority,O=POC.TEST
    client:     Issuer:      CN=Certificate Authority,O=POC.TEST
    client:     Valid From:  2026-12-11 11:03:06+00:00
    client:     Valid Until: 2046-12-11 11:03:06+00:00
    client:
    client: Enrolled in IPA realm POC.TEST
    client: Created /etc/ipa/default.conf
    client: Configured /etc/sssd/sssd.conf
    client: Systemwide CA database updated.
    client: Hostname (client.poc.test) does not have A/AAAA record.
    client: Failed to update DNS records.
    client: Missing A/AAAA record(s) for host client.poc.test: 192.168.56.11.
    client: Missing reverse record(s) for address(es): 192.168.56.11.
    client: Adding SSH public key from /etc/ssh/ssh_host_ed25519_key.pub
    client: Adding SSH public key from /etc/ssh/ssh_host_rsa_key.pub
    client: Adding SSH public key from /etc/ssh/ssh_host_ecdsa_key.pub
    client: host_mod: cannot connect to 'https://ipa.poc.test/ipa/session/json': [SYS] unknown error (_ssl.c:2501)
    client: Failed to upload host SSH public keys.
    client: SSSD enabled
    client: Configured /etc/openldap/ldap.conf
    client: Configured /etc/ssh/ssh_config
    client: Configured /etc/ssh/sshd_config.d/04-ipa.conf
    client: Configuring poc.test as NIS domain.
    client: Configured /etc/krb5.conf for IPA realm POC.TEST
    client: Client configuration complete.
    client: The ipa-client-install command was successful
    client: This program will set up IPA client.
    client: Version 4.13.4
    client:
    client:
    client: ipa-client-install completed.
    client: SSSD is running.
    client: Waiting for the central account alice...
    client: Checking Kerberos configuration...
    client:
    client: Central user record:
    client: alice:*:110800003:110800003:Alice Tester:/home/alice:/bin/sh
    client:
    client: Central identity and group membership:
    client: uid=110800003(alice) gid=110800003(alice) groups=110800003(alice),110800004(linux-admins)
    client:
    client: SSSD service status:
    client: active
    client:
    client: IPA client configuration:
    client: basedn = dc=poc,dc=test
    client: realm = POC.TEST
    client: domain = poc.test
    client: server = ipa.poc.test
    client: host = client.poc.test
    client:
    client: ============================================================
    client: FreeIPA client provisioning completed successfully.
    client: Client:     client.poc.test
    client: IPA server: ipa.poc.test
    client: Test user:  alice
    client: Validation: /root/POC-CLIENT-VALIDATION.txt
    client: Log:        /var/log/freeipa-poc-client-provision.log
    client: ============================================================
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\FreeIPA_lab> vagrant ssh
Last login: Fri Dec 11 09:09:21 2026 from 10.0.2.2
[vagrant@ipa ~]$ whoami
vagrant
[vagrant@ipa ~]$ exit
logout
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\FreeIPA_lab> vagrant status
Current machine states:

ipa                       running (virtualbox)
client                    running (virtualbox)

This environment represents multiple VMs. The VMs are all listed
above with their current state. For more information about a specific
VM, run `vagrant status NAME`.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\FreeIPA_lab> vagrant ssh client
[vagrant@client ~]$ whoami
vagrant
```

```
[vagrant@client ~]$ hostname -f
client.poc.test
```

```
[vagrant@client ~]$ getent passwd alice
alice:*:110800003:110800003:Alice Tester:/home/alice:/bin/sh
```

```
[vagrant@client ~]$ id alice
uid=110800003(alice) gid=110800003(alice) groups=110800003(alice),110800004(linux-admins)
```

```
[vagrant@client ~]$ sudo ipa-client-install --unattended
This program will set up IPA client.
Version 4.13.4

IPA client is already configured on this system.
If you want to reinstall the IPA client, uninstall it first using 'ipa-client-install --uninstall'.
The ipa-client-install command failed. See /var/log/ipaclient-install.log for more information
```

```
[vagrant@client ~]$ sudo grep -E '^(host|realm|domain|server)' /etc/ipa/default.conf
realm = POC.TEST
domain = poc.test
server = ipa.poc.test
host = client.poc.test
```

```
[vagrant@client ~]$ getent passwd alice
alice:*:110800003:110800003:Alice Tester:/home/alice:/bin/sh
```

```
[vagrant@client ~]$ id alice
uid=110800003(alice) gid=110800003(alice) groups=110800003(alice),110800004(linux-admins)
```

```
[vagrant@client ~]$ sudo grep -E '^(host|realm|domain|server)' /etc/ipa/default.conf
realm = POC.TEST
domain = poc.test
server = ipa.poc.test
host = client.poc.test
```

```
[vagrant@client ~]$ ssh alice@localhost
The authenticity of host 'localhost (<no hostip for proxy command>)' can't be established.
ED25519 key fingerprint is SHA256:DVU+0pb2h+mgOBlZ7TiRglAx9Cp/XjLYw5ocEm6tKmk.
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added 'localhost' (ED25519) to the list of known hosts.
(alice@localhost) Password:
(alice@localhost) Password expired. Change your password now.
Current Password:
Password change failed. Server message: Old password not accepted.

(alice@localhost) Password:
(alice@localhost) Password:
Received disconnect from UNKNOWN port 65535:2: Too many authentication failures
Disconnected from UNKNOWN port 65535
```

```
[vagrant@client ~]$ whoami
vagrant
```

```
[vagrant@client ~]$ ssh alice@localhost
(alice@localhost) Password:
(alice@localhost) Password expired. Change your password now.
Current Password:
Password change failed. Server message: Old password not accepted.
(alice@localhost) Password:
(alice@localhost) Password expired. Change your password now.
Current Password:
(alice@localhost) New password:
(alice@localhost) Retype new password:
Last failed login: Fri Dec 11 09:26:10 -03 2026 from ::1 on ssh:notty
There were 4 failed login attempts since the last successful login.
```

```
[alice@client ~]$ whoami
alice
```

```
[alice@client ~]$ hostname -f
client.poc.test
```

```
[alice@client ~]$ pwd
/home/alice
```

```
[alice@client ~]$ id
uid=110800003(alice) gid=110800003(alice) groups=110800003(alice),110800004(linux-admins)
```

```
[alice@client ~]$ sudo -l
Matching Defaults entries for alice on client:
    !visiblepw, always_set_home, match_group_by_gid,
    always_query_group_plugin, env_reset, env_keep="COLORS DISPLAY HOSTNAME
    HISTSIZE KDEDIR LS_COLORS", env_keep+="MAIL PS1 PS2 QTDIR USERNAME LANG
    LC_ADDRESS LC_CTYPE", env_keep+="LC_COLLATE LC_IDENTIFICATION
    LC_MEASUREMENT LC_MESSAGES", env_keep+="LC_MONETARY LC_NAME LC_NUMERIC
    LC_PAPER LC_TELEPHONE", env_keep+="LC_TIME LC_ALL LANGUAGE LINGUAS
    _XKB_CHARSET XAUTHORITY", secure_path=/sbin\:/bin\:/usr/sbin\:/usr/bin

User alice may run the following commands on client:
    (root) NOPASSWD: ALL
```

```
[alice@client ~]$ sudo whoami
root
```

```
[alice@client ~]$ sudo sss_cache -E
```

```
[alice@client ~]$ sudo systemctl restart sssd

We trust you have received the usual lecture from the local System
Administrator. It usually boils down to these three things:

    #1) Respect the privacy of others.
    #2) Think before you type.
    #3) With great power comes great responsibility.

For security reasons, the password you type will not be visible.

[sudo] password for alice:
alice is not allowed to run sudo on client.
```

```
[alice@client ~]$ exit
logout
Connection to localhost closed.
```

```
[vagrant@client ~]$ ssh alice@localhost
(alice@localhost) Password:
Last login: Fri Dec 11 09:26:47 2026 from ::1
```

```
[alice@client ~]$ id
uid=110800003(alice) gid=110800003(alice) groups=110800003(alice)
```

```
[alice@client ~]$ sudo -l
[sudo] password for alice:
Sorry, try again.
[sudo] password for alice:
Sorry, user alice may not run sudo on client.
````

```
[alice@client ~]$ sudo sss_cache -E
[sudo] password for alice:
alice is not allowed to run sudo on client.
```

```
[alice@client ~]$ sudo systemctl restart sssd
[sudo] password for alice:
alice is not allowed to run sudo on client.
```

```
[alice@client ~]$ id
uid=110800003(alice) gid=110800003(alice) groups=110800003(alice)
```

```
[alice@client ~]$ sudo -l
[sudo] password for alice:
Sorry, user alice may not run sudo on client.
```

```
[alice@client ~]$ sudo whoami
[sudo] password for alice:
alice is not allowed to run sudo on client.
```

```
[alice@client ~]$ sudo sss_cache -E
[sudo] password for alice:
alice is not allowed to run sudo on client.
```

```
[alice@client ~]$ exit
logout
Connection to localhost closed.
```

```
[vagrant@client ~]$ sudo sss_cache -E
[vagrant@client ~]$ sudo systemctl restart sssd
```

```
[vagrant@client ~]$ ssh alice@localhost
(alice@localhost) Password:
Last login: Fri Dec 11 10:41:53 2026 from ::1
```

```
[alice@client ~]$ id
uid=110800003(alice) gid=110800003(alice) groups=110800003(alice),110800004(linux-admins)
```

```
[alice@client ~]$ sudo -l
Matching Defaults entries for alice on client:
    !visiblepw, always_set_home, match_group_by_gid,
    always_query_group_plugin, env_reset, env_keep="COLORS DISPLAY HOSTNAME
    HISTSIZE KDEDIR LS_COLORS", env_keep+="MAIL PS1 PS2 QTDIR USERNAME LANG
    LC_ADDRESS LC_CTYPE", env_keep+="LC_COLLATE LC_IDENTIFICATION
    LC_MEASUREMENT LC_MESSAGES", env_keep+="LC_MONETARY LC_NAME LC_NUMERIC
    LC_PAPER LC_TELEPHONE", env_keep+="LC_TIME LC_ALL LANGUAGE LINGUAS
    _XKB_CHARSET XAUTHORITY", secure_path=/sbin\:/bin\:/usr/sbin\:/usr/bin

User alice may run the following commands on client:
    (root) NOPASSWD: ALL
```

```
[alice@client ~]$ sudo whoami
root
```
