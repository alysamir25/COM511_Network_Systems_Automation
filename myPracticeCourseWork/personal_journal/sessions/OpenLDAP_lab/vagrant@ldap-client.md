Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_client> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Importing base box 'bento/ubuntu-22.04'...
==> default: Matching MAC address for NAT networking...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Setting the name of the VM: OpenLDAP_client_default_1796828614601_26334
==> default: Fixed port collision for 22 => 2222. Now on port 2200.
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2200 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2200
    default: SSH username: vagrant
    default: SSH auth method: private key
    default: Warning: Connection reset. Retrying...
    default: Warning: Connection reset. Retrying...
    default: Warning: Connection aborted. Retrying...
    default:
    default: Vagrant insecure key detected. Vagrant will automatically replace
    default: this with a newly generated keypair for better security.
    default:
    default: Inserting generated public key within guest...
    default: Removing insecure key from the guest if it's present...
    default: Key inserted! Disconnecting and reconnecting using new SSH key...
==> default: Machine booted and ready!
==> default: Checking for guest additions in VM...
==> default: Setting hostname...
==> default: Configuring and enabling network interfaces...
==> default: Mounting shared folders...
    default: C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab/OpenLDAP_client => /vagrant
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_client> vagrant ssh
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Oct 23 10:31:57 PM UTC 2025

  System load:             1.19
  Usage of /:              21.3% of 30.34GB
  Memory usage:            7%
  Swap usage:              0%
  Processes:               159
  Users logged in:         0
  IPv4 address for enp0s3: 10.0.2.15
  IPv6 address for enp0s3: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
vagrant@ldap-client:~$ ip addr
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 08:00:27:16:dd:ef brd ff:ff:ff:ff:ff:ff
    altname enp0s3
    inet 10.0.2.15/24 metric 100 brd 10.0.2.255 scope global dynamic eth0
       valid_lft 86379sec preferred_lft 86379sec
    inet6 fd17:625c:f037:2:a00:27ff:fe16:ddef/64 scope global dynamic mngtmpaddr noprefixroute
       valid_lft 86379sec preferred_lft 14379sec
    inet6 fe80::a00:27ff:fe16:ddef/64 scope link
       valid_lft forever preferred_lft forever
3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 08:00:27:4e:16:66 brd ff:ff:ff:ff:ff:ff
    altname enp0s8
    inet 192.168.33.10/24 brd 192.168.33.255 scope global eth1
       valid_lft forever preferred_lft forever
    inet6 fe80::a00:27ff:fe4e:1666/64 scope link
       valid_lft forever preferred_lft forever
```

```
vagrant@ldap-client:~$ ping -c 4 192.168.33.253
PING 192.168.33.253 (192.168.33.253) 56(84) bytes of data.
64 bytes from 192.168.33.253: icmp_seq=1 ttl=64 time=12.9 ms
64 bytes from 192.168.33.253: icmp_seq=2 ttl=64 time=3.78 ms
64 bytes from 192.168.33.253: icmp_seq=3 ttl=64 time=3.46 ms
64 bytes from 192.168.33.253: icmp_seq=4 ttl=64 time=3.00 ms

--- 192.168.33.253 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss, time 3006ms
rtt min/avg/max/mdev = 3.002/5.796/12.939/4.133 ms
```

```
vagrant@ldap-client:~$ sudo apt update
Get:1 http://security.ubuntu.com/ubuntu jammy-security InRelease [129 kB]
Hit:2 http://us.archive.ubuntu.com/ubuntu jammy InRelease
Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates InRelease [128 kB]
Get:4 http://us.archive.ubuntu.com/ubuntu jammy-backports InRelease [127 kB]
Ign:5 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages
Get:6 http://security.ubuntu.com/ubuntu jammy-security/main Translation-en [532 kB]
Get:7 http://security.ubuntu.com/ubuntu jammy-security/restricted amd64 Packages [6,800 kB]
Ign:8 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages
Ign:9 http://us.archive.ubuntu.com/ubuntu jammy-updates/main Translation-en
Get:10 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted amd64 Packages [7,045 kB]
Get:11 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted Translation-en [1,349 kB]
Get:12 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe amd64 Packages [1,328 kB]
Get:13 http://security.ubuntu.com/ubuntu jammy-security/restricted Translation-en [1,303kB]
Get:14 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe Translation-en [341 kB]
Get:15 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse amd64 Packages [86.3kB]
Get:16 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse Translation-en [16.4kB]
Ign:17 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages
Get:8 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages [4,087 kB]
Err:8 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages
  File has unexpected size (4086324 != 4087136). Mirror sync in progress? [IP: 91.189.91.82 80]
  Hashes of expected file:
   - Filesize:4087136 [weak]
   - SHA256:0204287248f9055298fb4bc183e35e3b4734f85704891973d08e62de7e9abfc3
   - SHA1:d3ffaae4606bd73e04d4565e81e65c2346203d55 [weak]
   - MD5Sum:1b05f13a7e111b43732ec2eea3c1e439 [weak]
  Release file created at: Wed, 09 Dec 2026 10:37:10 +0000
Get:18 http://security.ubuntu.com/ubuntu jammy-security/universe Translation-en [254 kB]
Get:9 http://us.archive.ubuntu.com/ubuntu jammy-updates/main Translation-en [597 kB]
Err:9 http://us.archive.ubuntu.com/ubuntu jammy-updates/main Translation-en

Get:19 http://us.archive.ubuntu.com/ubuntu jammy-backports/main amd64 Packages [70.2 kB]
Get:20 http://security.ubuntu.com/ubuntu jammy-security/multiverse amd64 Packages [88.5 kB]
Get:21 http://security.ubuntu.com/ubuntu jammy-security/multiverse Translation-en [13.9 kB]
Get:22 http://us.archive.ubuntu.com/ubuntu jammy-backports/main Translation-en [11.4 kB]
Get:5 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages [3,830 kB]
Err:5 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages
  File has unexpected size (3829832 != 3829556). Mirror sync in progress? [IP: 91.189.92.23 80]
  Hashes of expected file:
   - Filesize:3829556 [weak]
   - SHA256:7d4d901904ced900d291509f71061232c663039993074780071128fe928106e5
   - SHA1:5af8a4e4da6bc9ede4d3747c5d6403513ea8e99c [weak]
   - MD5Sum:5bfd0465dee7770f5f50e612c2bb3476 [weak]
  Release file created at: Wed, 09 Dec 2026 14:15:01 +0000
Get:17 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages [1,097 kB]
Err:17 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages

Get:23 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe amd64 Packages [30.8kB]
Get:24 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe Translation-en [16.9kB]
Fetched 19.7 MB in 39s (510 kB/s)
Reading package lists... Done
E: Failed to fetch http://security.ubuntu.com/ubuntu/dists/jammy-security/main/binary-amd64/Packages.xz  File has unexpected size (3829832 != 3829556). Mirror sync in progress? [IP: 91.189.92.23 80]
   Hashes of expected file:
    - Filesize:3829556 [weak]
    - SHA256:7d4d901904ced900d291509f71061232c663039993074780071128fe928106e5
    - SHA1:5af8a4e4da6bc9ede4d3747c5d6403513ea8e99c [weak]
    - MD5Sum:5bfd0465dee7770f5f50e612c2bb3476 [weak]
   Release file created at: Wed, 09 Dec 2026 14:15:01 +0000
E: Failed to fetch http://security.ubuntu.com/ubuntu/dists/jammy-security/universe/binary-amd64/Packages.xz
E: Failed to fetch http://us.archive.ubuntu.com/ubuntu/dists/jammy-updates/main/binary-amd64/Packages.xz  File has unexpected size (4086324 != 4087136). Mirror sync in progress?[IP: 91.189.91.82 80]
   Hashes of expected file:
    - Filesize:4087136 [weak]
    - SHA256:0204287248f9055298fb4bc183e35e3b4734f85704891973d08e62de7e9abfc3
    - SHA1:d3ffaae4606bd73e04d4565e81e65c2346203d55 [weak]
    - MD5Sum:1b05f13a7e111b43732ec2eea3c1e439 [weak]
   Release file created at: Wed, 09 Dec 2026 10:37:10 +0000
E: Failed to fetch http://us.archive.ubuntu.com/ubuntu/dists/jammy-updates/main/i18n/Translation-en.xz
E: Some index files failed to download. They have been ignored, or old ones used instead.
```

```
vagrant@ldap-client:~$ sudo apt install -y ldap-utils
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
Suggested packages:
  libsasl2-modules-gssapi-mit | libsasl2-modules-gssapi-heimdal
The following NEW packages will be installed:
  ldap-utils
0 upgraded, 1 newly installed, 0 to remove and 2 not upgraded.
Need to get 147 kB of archives.
After this operation, 712 kB of additional disk space will be used.
Err:1 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 ldap-utils amd64 2.5.19+dfsg-0ubuntu0.22.04.1
  404  Not Found [IP: 91.189.91.82 80]
E: Failed to fetch http://us.archive.ubuntu.com/ubuntu/pool/main/o/openldap/ldap-utils_2.5.19%2bdfsg-0ubuntu0.22.04.1_amd64.deb  404  Not Found [IP: 91.189.91.82 80]
E: Unable to fetch some archives, maybe run apt-get update or try with --fix-missing?
```

```
vagrant@ldap-client:~$ sudo apt clean
vagrant@ldap-client:~$ sudo rm -rf /var/lib/apt/lists/*
vagrant@ldap-client:~$ sudo apt update
Get:1 http://security.ubuntu.com/ubuntu jammy-security InRelease [129 kB]
Get:2 http://us.archive.ubuntu.com/ubuntu jammy InRelease [270 kB]
Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates InRelease [128 kB]
Get:4 http://us.archive.ubuntu.com/ubuntu jammy-backports InRelease [127 kB]
Get:5 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages [3,830 kB]
Get:6 http://security.ubuntu.com/ubuntu jammy-security/main Translation-en [532 kB]
Get:7 http://security.ubuntu.com/ubuntu jammy-security/restricted amd64 Packages [6,800 kB]
Get:8 http://us.archive.ubuntu.com/ubuntu jammy/main amd64 Packages [1,395 kB]
Get:9 http://security.ubuntu.com/ubuntu jammy-security/restricted Translation-en [1,303 kB]
Get:10 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages [1,097 kB]
Get:11 http://security.ubuntu.com/ubuntu jammy-security/universe Translation-en [254 kB]
Get:12 http://security.ubuntu.com/ubuntu jammy-security/multiverse amd64 Packages [88.5 kB]
Get:13 http://security.ubuntu.com/ubuntu jammy-security/multiverse Translation-en [13.9 kB]
Get:14 http://us.archive.ubuntu.com/ubuntu jammy/main Translation-en [510 kB]
Get:15 http://us.archive.ubuntu.com/ubuntu jammy/restricted amd64 Packages [129 kB]
Get:16 http://us.archive.ubuntu.com/ubuntu jammy/restricted Translation-en [18.6 kB]
Get:17 http://us.archive.ubuntu.com/ubuntu jammy/universe amd64 Packages [14.1 MB]
Get:18 http://us.archive.ubuntu.com/ubuntu jammy/universe Translation-en [5,652 kB]
Get:19 http://us.archive.ubuntu.com/ubuntu jammy/multiverse amd64 Packages [217 kB]
Get:20 http://us.archive.ubuntu.com/ubuntu jammy/multiverse Translation-en [112 kB]
Ign:21 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages
Ign:22 http://us.archive.ubuntu.com/ubuntu jammy-updates/main Translation-en
Get:23 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted amd64 Packages [7,045 kB]
Get:24 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted Translation-en [1,349 kB]
Get:25 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe amd64 Packages [1,328 kB]
Get:26 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe Translation-en [341 kB]
Get:27 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse amd64 Packages [86.3kB]
Get:28 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse Translation-en [16.4kB]
Get:29 http://us.archive.ubuntu.com/ubuntu jammy-backports/main amd64 Packages [70.2 kB]
Get:30 http://us.archive.ubuntu.com/ubuntu jammy-backports/main Translation-en [11.4 kB]
Get:31 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe amd64 Packages [30.8kB]
Get:32 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe Translation-en [16.9kB]
Get:21 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages [4,087 kB]
Err:21 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages
  File has unexpected size (4086324 != 4087136). Mirror sync in progress? [IP: 91.189.91.82 80]
  Hashes of expected file:
   - Filesize:4087136 [weak]
   - SHA256:0204287248f9055298fb4bc183e35e3b4734f85704891973d08e62de7e9abfc3
   - SHA1:d3ffaae4606bd73e04d4565e81e65c2346203d55 [weak]
   - MD5Sum:1b05f13a7e111b43732ec2eea3c1e439 [weak]
  Release file created at: Wed, 09 Dec 2026 10:37:10 +0000
Get:22 http://us.archive.ubuntu.com/ubuntu jammy-updates/main Translation-en [597 kB]
Fetched 47.6 MB in 1min 32s (520 kB/s)
Reading package lists... Done
E: Failed to fetch http://us.archive.ubuntu.com/ubuntu/dists/jammy-updates/main/binary-amd64/Packages.xz  File has unexpected size (4086324 != 4087136). Mirror sync in progress?[IP: 91.189.91.82 80]
   Hashes of expected file:
    - Filesize:4087136 [weak]
    - SHA256:0204287248f9055298fb4bc183e35e3b4734f85704891973d08e62de7e9abfc3
    - SHA1:d3ffaae4606bd73e04d4565e81e65c2346203d55 [weak]
    - MD5Sum:1b05f13a7e111b43732ec2eea3c1e439 [weak]
   Release file created at: Wed, 09 Dec 2026 10:37:10 +0000
E: Some index files failed to download. They have been ignored, or old ones used instead.
```

```
vagrant@ldap-client:~$ sudo sed -i 's|us.archive.ubuntu.com|archive.ubuntu.com|g' /etc/apt/sources.list
vagrant@ldap-client:~$ sudo apt clean
vagrant@ldap-client:~$ sudo rm -rf /var/lib/apt/lists/*
vagrant@ldap-client:~$ sudo apt update
Get:1 http://security.ubuntu.com/ubuntu jammy-security InRelease [129 kB]
Get:2 http://archive.ubuntu.com/ubuntu jammy InRelease [270 kB]
Get:3 http://archive.ubuntu.com/ubuntu jammy-updates InRelease [128 kB]
Get:4 http://archive.ubuntu.com/ubuntu jammy-backports InRelease [127 kB]
Get:5 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages [3,830 kB]
Get:6 http://archive.ubuntu.com/ubuntu jammy/main amd64 Packages [1,395 kB]
Get:7 http://archive.ubuntu.com/ubuntu jammy/main Translation-en [510 kB]
Get:8 http://archive.ubuntu.com/ubuntu jammy/restricted amd64 Packages [129 kB]
Get:9 http://archive.ubuntu.com/ubuntu jammy/restricted Translation-en [18.6 kB]
Get:10 http://archive.ubuntu.com/ubuntu jammy/universe amd64 Packages [14.1 MB]
Get:11 http://security.ubuntu.com/ubuntu jammy-security/main Translation-en [532 kB]
Get:12 http://security.ubuntu.com/ubuntu jammy-security/restricted amd64 Packages [6,800kB]
Get:13 http://archive.ubuntu.com/ubuntu jammy/universe Translation-en [5,652 kB]
Get:14 http://archive.ubuntu.com/ubuntu jammy/multiverse amd64 Packages [217 kB]
Get:15 http://archive.ubuntu.com/ubuntu jammy/multiverse Translation-en [112 kB]
Get:16 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages [4,087 kB]
Get:17 http://archive.ubuntu.com/ubuntu jammy-updates/main Translation-en [597 kB]
Get:18 http://archive.ubuntu.com/ubuntu jammy-updates/restricted amd64 Packages [7,045 kB]
Get:19 http://archive.ubuntu.com/ubuntu jammy-updates/restricted Translation-en [1,349 kB]
Get:20 http://archive.ubuntu.com/ubuntu jammy-updates/universe amd64 Packages [1,328 kB]
Get:21 http://archive.ubuntu.com/ubuntu jammy-updates/universe Translation-en [341 kB]
Get:22 http://archive.ubuntu.com/ubuntu jammy-updates/multiverse amd64 Packages [86.3 kB]
Get:23 http://archive.ubuntu.com/ubuntu jammy-updates/multiverse Translation-en [16.4 kB]
Get:24 http://archive.ubuntu.com/ubuntu jammy-backports/main amd64 Packages [70.2 kB]
Get:25 http://archive.ubuntu.com/ubuntu jammy-backports/main Translation-en [11.4 kB]
Get:26 http://archive.ubuntu.com/ubuntu jammy-backports/universe amd64 Packages [30.8 kB]
Get:27 http://archive.ubuntu.com/ubuntu jammy-backports/universe Translation-en [16.9 kB]
Get:28 http://security.ubuntu.com/ubuntu jammy-security/restricted Translation-en [1,303kB]
Get:29 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages [1,097 kB]
Get:30 http://security.ubuntu.com/ubuntu jammy-security/universe Translation-en [254 kB]
Get:31 http://security.ubuntu.com/ubuntu jammy-security/multiverse amd64 Packages [88.5 kB]
Get:32 http://security.ubuntu.com/ubuntu jammy-security/multiverse Translation-en [13.9 kB]
Fetched 51.7 MB in 1min 1s (841 kB/s)
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
220 packages can be upgraded. Run 'apt list --upgradable' to see them.
vagrant@ldap-client:~$ sudo apt install -y ldap-utils
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following additional packages will be installed:
  libldap-2.5-0
Suggested packages:
  libsasl2-modules-gssapi-mit | libsasl2-modules-gssapi-heimdal
The following NEW packages will be installed:
  ldap-utils
The following packages will be upgraded:
  libldap-2.5-0
1 upgraded, 1 newly installed, 0 to remove and 219 not upgraded.
Need to get 331 kB of archives.
After this operation, 712 kB of additional disk space will be used.
Get:1 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libldap-2.5-0 amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [184 kB]
Get:2 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 ldap-utils amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [147 kB]
Fetched 331 kB in 2s (220 kB/s)
(Reading database ... 45823 files and directories currently installed.)
Preparing to unpack .../libldap-2.5-0_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
Unpacking libldap-2.5-0:amd64 (2.5.20+dfsg-0ubuntu0.22.04.1) over (2.5.19+dfsg-0ubuntu0.22.04.1) ...
Selecting previously unselected package ldap-utils.
Preparing to unpack .../ldap-utils_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
Unpacking ldap-utils (2.5.20+dfsg-0ubuntu0.22.04.1) ...
Setting up libldap-2.5-0:amd64 (2.5.20+dfsg-0ubuntu0.22.04.1) ...
Setting up ldap-utils (2.5.20+dfsg-0ubuntu0.22.04.1) ...
Processing triggers for libc-bin (2.35-0ubuntu3.11) ...
Processing triggers for man-db (2.10.2-1) ...
Scanning processes...
Scanning candidates...
Scanning linux images...

Running kernel seems to be up-to-date.

Restarting services...
 systemctl restart packagekit.service

No containers need to be restarted.

No user sessions are running outdated binaries.

No VM guests are running outdated hypervisor (qemu) binaries on this host.
```

```
vagrant@ldap-client:~$ ldapsearch -x -H ldap://192.168.33.253 -b "dc=example,dc=com" "(uid=alice)" uid cn
# extended LDIF
#
# LDAPv3
# base <dc=example,dc=com> with scope subtree
# filter: (uid=alice)
# requesting: uid cn
#

# alice, people, example.com
dn: uid=alice,ou=people,dc=example,dc=com
uid: alice
cn: alice doe

# search result
search: 2
result: 0 Success

# numResponses: 2
# numEntries: 1
```

```
vagrant@ldap-client:~$ sudo apt install -y sssd-ldap sssd-tools libpam-sss libnss-sss ldap-utils
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
ldap-utils is already the newest version (2.5.20+dfsg-0ubuntu0.22.04.1).
The following additional packages will be installed:
  cracklib-runtime libavahi-client3 libavahi-common-data libavahi-common3
  libbasicobjects0 libc-ares2 libcollection4 libcrack2 libcups2 libdhash1
  libini-config5 libipa-hbac0 libldb2 libnfsidmap1 libnl-route-3-200 libpam-pwquality
  libpath-utils1 libpwquality-common libpwquality1 libref-array1 libsasl2-modules
  libsasl2-modules-gssapi-mit libsmbclient libsss-certmap0 libsss-idmap0
  libsss-nss-idmap0 libtalloc2 libtdb1 libtevent0 libwbclient0 python3-ldb python3-sss
  python3-talloc samba-libs sssd sssd-ad sssd-ad-common sssd-common sssd-dbus sssd-ipa
  sssd-krb5 sssd-krb5-common sssd-proxy wamerican
Suggested packages:
  cups-common libsasl2-modules-ldap libsasl2-modules-otp libsasl2-modules-sql adcli
  libsss-sudo
The following NEW packages will be installed:
  cracklib-runtime libavahi-client3 libavahi-common-data libavahi-common3
  libbasicobjects0 libc-ares2 libcollection4 libcrack2 libcups2 libdhash1
  libini-config5 libipa-hbac0 libldb2 libnfsidmap1 libnl-route-3-200 libnss-sss
  libpam-pwquality libpam-sss libpath-utils1 libpwquality-common libpwquality1
  libref-array1 libsasl2-modules-gssapi-mit libsmbclient libsss-certmap0 libsss-idmap0
  libsss-nss-idmap0 libtalloc2 libtdb1 libtevent0 libwbclient0 python3-ldb python3-sss
  python3-talloc samba-libs sssd sssd-ad sssd-ad-common sssd-common sssd-dbus sssd-ipa
  sssd-krb5 sssd-krb5-common sssd-ldap sssd-proxy sssd-tools wamerican
The following packages will be upgraded:
  libsasl2-modules
1 upgraded, 47 newly installed, 0 to remove and 218 not upgraded.
Need to get 10.3 MB of archives.
After this operation, 41.1 MB of additional disk space will be used.
Err:1 http://security.ubuntu.com/ubuntu jammy-security/main amd64 libcups2 amd64 2.4.1op1-1ubuntu4.23
  404  Not Found [IP: 91.189.92.23 80]
Get:2 http://archive.ubuntu.com/ubuntu jammy/main amd64 libtalloc2 amd64 2.3.3-2build1 [25.6 kB]
Get:3 http://archive.ubuntu.com/ubuntu jammy/main amd64 libtevent0 amd64 0.11.0-1build1 [39.2 kB]
Get:4 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libwbclient0 amd64 2:4.15.13+dfsg-0ubuntu1.14 [273 kB]
Get:5 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libavahi-common-data amd64 0.8-5ubuntu5.5 [24.0 kB]
Get:6 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libavahi-common3 amd64 0.8-5ubuntu5.5 [23.9 kB]
Get:7 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libavahi-client3 amd64 0.8-5ubuntu5.5 [28.1 kB]
Get:8 http://archive.ubuntu.com/ubuntu jammy/main amd64 libtdb1 amd64 1.4.5-2build1 [46.4 kB]
Get:9 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libldb2 amd64 2:2.4.4-0ubuntu0.22.04.3 [154 kB]
Get:10 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 python3-ldb amd64 2:2.4.4-0ubuntu0.22.04.3 [41.7 kB]
Get:11 http://archive.ubuntu.com/ubuntu jammy/main amd64 python3-talloc amd64 2.3.3-2build1 [13.0 kB]
Get:12 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 samba-libs amd64 2:4.15.13+dfsg-0ubuntu1.14 [6,280 kB]
Get:13 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsmbclient amd64 2:4.15.13+dfsg-0ubuntu1.14 [65.9 kB]
Get:14 http://archive.ubuntu.com/ubuntu jammy/main amd64 libcrack2 amd64 2.9.6-3.4build4[29.6 kB]
Get:15 http://archive.ubuntu.com/ubuntu jammy/main amd64 cracklib-runtime amd64 2.9.6-3.4build4 [149 kB]
Get:16 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libnfsidmap1 amd64 1:2.6.1-1ubuntu1.2 [42.9 kB]
Get:17 http://archive.ubuntu.com/ubuntu jammy/main amd64 libnl-route-3-200 amd64 3.5.0-0.1 [180 kB]
Get:18 http://archive.ubuntu.com/ubuntu jammy/main amd64 libpwquality-common all 1.4.4-1build2 [7,642 B]
Get:19 http://archive.ubuntu.com/ubuntu jammy/main amd64 libpwquality1 amd64 1.4.4-1build2 [13.4 kB]
Get:20 http://archive.ubuntu.com/ubuntu jammy/main amd64 libpam-pwquality amd64 1.4.4-1build2 [11.8 kB]
Get:21 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsasl2-modules amd64 2.1.27+dfsg2-3ubuntu1.4 [69.0 kB]
Get:22 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsasl2-modules-gssapi-mit amd64 2.1.27+dfsg2-3ubuntu1.4 [31.5 kB]
Get:23 http://archive.ubuntu.com/ubuntu jammy/main amd64 wamerican all 2020.12.07-2 [236kB]
Get:24 http://archive.ubuntu.com/ubuntu jammy/main amd64 libbasicobjects0 amd64 0.6.2-1 [6,160 B]
Get:25 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libc-ares2 amd64 1.18.1-1ubuntu0.22.04.4 [45.2 kB]
Get:26 http://archive.ubuntu.com/ubuntu jammy/main amd64 libcollection4 amd64 0.6.2-1 [23.9 kB]
Get:27 http://archive.ubuntu.com/ubuntu jammy/main amd64 libdhash1 amd64 0.6.2-1 [9,150 B]
Get:28 http://archive.ubuntu.com/ubuntu jammy/main amd64 libpath-utils1 amd64 0.6.2-1 [9,254 B]
Get:29 http://archive.ubuntu.com/ubuntu jammy/main amd64 libref-array1 amd64 0.6.2-1 [7,720 B]
Get:30 http://archive.ubuntu.com/ubuntu jammy/main amd64 libini-config5 amd64 0.6.2-1 [44.5 kB]
Get:31 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libipa-hbac0 amd64 2.6.3-1ubuntu3.10 [11.7 kB]
Get:32 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libnss-sss amd64 2.6.3-1ubuntu3.10 [24.2 kB]
Get:33 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libpam-sss amd64 2.6.3-1ubuntu3.10 [41.2 kB]
Get:34 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsss-certmap0 amd64 2.6.3-1ubuntu3.10 [35.3 kB]
Get:35 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsss-idmap0 amd64 2.6.3-1ubuntu3.10 [16.4 kB]
Get:36 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsss-nss-idmap0 amd642.6.3-1ubuntu3.10 [22.3 kB]
Get:37 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 python3-sss amd64 2.6.3-1ubuntu3.10 [41.7 kB]
Get:38 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-common amd64 2.6.3-1ubuntu3.10 [1,131 kB]
Get:39 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-ad-common amd64 2.6.3-1ubuntu3.10 [76.0 kB]
Get:40 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-krb5-common amd64 2.6.3-1ubuntu3.10 [80.5 kB]
Get:41 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-ad amd64 2.6.3-1ubuntu3.10 [138 kB]
Get:42 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-ipa amd64 2.6.3-1ubuntu3.10 [221 kB]
Get:43 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-krb5 amd64 2.6.3-1ubuntu3.10 [14.0 kB]
Get:44 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-ldap amd64 2.6.3-1ubuntu3.10 [32.5 kB]
Get:45 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-proxy amd64 2.6.3-1ubuntu3.10 [43.2 kB]
Get:46 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd amd64 2.6.3-1ubuntu3.10 [4,114 B]
Get:47 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-dbus amd64 2.6.3-1ubuntu3.10 [106 kB]
Get:48 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-tools amd64 2.6.3-1ubuntu3.10 [92.4 kB]
Fetched 10.1 MB in 24s (424 kB/s)
E: Failed to fetch http://security.ubuntu.com/ubuntu/pool/main/c/cups/libcups2_2.4.1op1-1ubuntu4.23_amd64.deb  404  Not Found [IP: 91.189.92.23 80]
E: Unable to fetch some archives, maybe run apt-get update or try with --fix-missing?
```

```
vagrant@ldap-client:~$ sudo apt clean
sudo apt update
Hit:1 http://archive.ubuntu.com/ubuntu jammy InRelease
Hit:2 http://archive.ubuntu.com/ubuntu jammy-updates InRelease
Hit:3 http://archive.ubuntu.com/ubuntu jammy-backports InRelease
Hit:4 http://security.ubuntu.com/ubuntu jammy-security InRelease
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
219 packages can be upgraded. Run 'apt list --upgradable' to see them.
```

```
vagrant@ldap-client:~$ sudo apt install -y sssd-ldap sssd-tools libpam-sss libnss-sss ldap-utils
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
ldap-utils is already the newest version (2.5.20+dfsg-0ubuntu0.22.04.1).
The following additional packages will be installed:
  cracklib-runtime libavahi-client3 libavahi-common-data libavahi-common3
  libbasicobjects0 libc-ares2 libcollection4 libcrack2 libcups2 libdhash1
  libini-config5 libipa-hbac0 libldb2 libnfsidmap1 libnl-route-3-200 libpam-pwquality
  libpath-utils1 libpwquality-common libpwquality1 libref-array1 libsasl2-modules
  libsasl2-modules-gssapi-mit libsmbclient libsss-certmap0 libsss-idmap0
  libsss-nss-idmap0 libtalloc2 libtdb1 libtevent0 libwbclient0 python3-ldb python3-sss
  python3-talloc samba-libs sssd sssd-ad sssd-ad-common sssd-common sssd-dbus sssd-ipa
  sssd-krb5 sssd-krb5-common sssd-proxy wamerican
Suggested packages:
  cups-common libsasl2-modules-ldap libsasl2-modules-otp libsasl2-modules-sql adcli
  libsss-sudo
The following NEW packages will be installed:
  cracklib-runtime libavahi-client3 libavahi-common-data libavahi-common3
  libbasicobjects0 libc-ares2 libcollection4 libcrack2 libcups2 libdhash1
  libini-config5 libipa-hbac0 libldb2 libnfsidmap1 libnl-route-3-200 libnss-sss
  libpam-pwquality libpam-sss libpath-utils1 libpwquality-common libpwquality1
  libref-array1 libsasl2-modules-gssapi-mit libsmbclient libsss-certmap0 libsss-idmap0
  libsss-nss-idmap0 libtalloc2 libtdb1 libtevent0 libwbclient0 python3-ldb python3-sss
  python3-talloc samba-libs sssd sssd-ad sssd-ad-common sssd-common sssd-dbus sssd-ipa
  sssd-krb5 sssd-krb5-common sssd-ldap sssd-proxy sssd-tools wamerican
The following packages will be upgraded:
  libsasl2-modules
1 upgraded, 47 newly installed, 0 to remove and 218 not upgraded.
Need to get 10.3 MB of archives.
After this operation, 41.1 MB of additional disk space will be used.
Get:1 http://archive.ubuntu.com/ubuntu jammy/main amd64 libtalloc2 amd64 2.3.3-2build1 [25.6 kB]
Get:2 http://security.ubuntu.com/ubuntu jammy-security/main amd64 libcups2 amd64 2.4.1op1-1ubuntu4.23 [267 kB]
Get:3 http://archive.ubuntu.com/ubuntu jammy/main amd64 libtevent0 amd64 0.11.0-1build1 [39.2 kB]
Get:4 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libwbclient0 amd64 2:4.15.13+dfsg-0ubuntu1.14 [273 kB]
Get:5 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libavahi-common-data amd64 0.8-5ubuntu5.5 [24.0 kB]
Get:6 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libavahi-common3 amd64 0.8-5ubuntu5.5 [23.9 kB]
Get:7 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libavahi-client3 amd64 0.8-5ubuntu5.5 [28.1 kB]
Get:8 http://archive.ubuntu.com/ubuntu jammy/main amd64 libtdb1 amd64 1.4.5-2build1 [46.4 kB]
Get:9 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libldb2 amd64 2:2.4.4-0ubuntu0.22.04.3 [154 kB]
Get:10 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 python3-ldb amd64 2:2.4.4-0ubuntu0.22.04.3 [41.7 kB]
Get:11 http://archive.ubuntu.com/ubuntu jammy/main amd64 python3-talloc amd64 2.3.3-2build1 [13.0 kB]
Get:12 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 samba-libs amd64 2:4.15.13+dfsg-0ubuntu1.14 [6,280 kB]
Get:13 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsmbclient amd64 2:4.15.13+dfsg-0ubuntu1.14 [65.9 kB]
Get:14 http://archive.ubuntu.com/ubuntu jammy/main amd64 libcrack2 amd64 2.9.6-3.4build4[29.6 kB]
Get:15 http://archive.ubuntu.com/ubuntu jammy/main amd64 cracklib-runtime amd64 2.9.6-3.4build4 [149 kB]
Get:16 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libnfsidmap1 amd64 1:2.6.1-1ubuntu1.2 [42.9 kB]
Get:17 http://archive.ubuntu.com/ubuntu jammy/main amd64 libnl-route-3-200 amd64 3.5.0-0.1 [180 kB]
Get:18 http://archive.ubuntu.com/ubuntu jammy/main amd64 libpwquality-common all 1.4.4-1build2 [7,642 B]
Get:19 http://archive.ubuntu.com/ubuntu jammy/main amd64 libpwquality1 amd64 1.4.4-1build2 [13.4 kB]
Get:20 http://archive.ubuntu.com/ubuntu jammy/main amd64 libpam-pwquality amd64 1.4.4-1build2 [11.8 kB]
Get:21 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsasl2-modules amd64 2.1.27+dfsg2-3ubuntu1.4 [69.0 kB]
Get:22 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsasl2-modules-gssapi-mit amd64 2.1.27+dfsg2-3ubuntu1.4 [31.5 kB]
Get:23 http://archive.ubuntu.com/ubuntu jammy/main amd64 wamerican all 2020.12.07-2 [236kB]
Get:24 http://archive.ubuntu.com/ubuntu jammy/main amd64 libbasicobjects0 amd64 0.6.2-1 [6,160 B]
Get:25 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libc-ares2 amd64 1.18.1-1ubuntu0.22.04.4 [45.2 kB]
Get:26 http://archive.ubuntu.com/ubuntu jammy/main amd64 libcollection4 amd64 0.6.2-1 [23.9 kB]
Get:27 http://archive.ubuntu.com/ubuntu jammy/main amd64 libdhash1 amd64 0.6.2-1 [9,150 B]
Get:28 http://archive.ubuntu.com/ubuntu jammy/main amd64 libpath-utils1 amd64 0.6.2-1 [9,254 B]
Get:29 http://archive.ubuntu.com/ubuntu jammy/main amd64 libref-array1 amd64 0.6.2-1 [7,720 B]
Get:30 http://archive.ubuntu.com/ubuntu jammy/main amd64 libini-config5 amd64 0.6.2-1 [44.5 kB]
Get:31 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libipa-hbac0 amd64 2.6.3-1ubuntu3.10 [11.7 kB]
Get:32 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libnss-sss amd64 2.6.3-1ubuntu3.10 [24.2 kB]
Get:33 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libpam-sss amd64 2.6.3-1ubuntu3.10 [41.2 kB]
Get:34 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsss-certmap0 amd64 2.6.3-1ubuntu3.10 [35.3 kB]
Get:35 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsss-idmap0 amd64 2.6.3-1ubuntu3.10 [16.4 kB]
Get:36 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 libsss-nss-idmap0 amd642.6.3-1ubuntu3.10 [22.3 kB]
Get:37 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 python3-sss amd64 2.6.3-1ubuntu3.10 [41.7 kB]
Get:38 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-common amd64 2.6.3-1ubuntu3.10 [1,131 kB]
Get:39 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-ad-common amd64 2.6.3-1ubuntu3.10 [76.0 kB]
Get:40 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-krb5-common amd64 2.6.3-1ubuntu3.10 [80.5 kB]
Get:41 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-ad amd64 2.6.3-1ubuntu3.10 [138 kB]
Get:42 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-ipa amd64 2.6.3-1ubuntu3.10 [221 kB]
Get:43 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-krb5 amd64 2.6.3-1ubuntu3.10 [14.0 kB]
Get:44 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-ldap amd64 2.6.3-1ubuntu3.10 [32.5 kB]
Get:45 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-proxy amd64 2.6.3-1ubuntu3.10 [43.2 kB]
Get:46 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd amd64 2.6.3-1ubuntu3.10 [4,114 B]
Get:47 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-dbus amd64 2.6.3-1ubuntu3.10 [106 kB]
Get:48 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 sssd-tools amd64 2.6.3-1ubuntu3.10 [92.4 kB]
Fetched 10.3 MB in 2s (5,233 kB/s)
Extracting templates from packages: 100%
Preconfiguring packages ...
Selecting previously unselected package libtalloc2:amd64.
(Reading database ... 45848 files and directories currently installed.)
Preparing to unpack .../00-libtalloc2_2.3.3-2build1_amd64.deb ...
Unpacking libtalloc2:amd64 (2.3.3-2build1) ...
Selecting previously unselected package libtevent0:amd64.
Preparing to unpack .../01-libtevent0_0.11.0-1build1_amd64.deb ...
Unpacking libtevent0:amd64 (0.11.0-1build1) ...
Selecting previously unselected package libwbclient0:amd64.
Preparing to unpack .../02-libwbclient0_2%3a4.15.13+dfsg-0ubuntu1.14_amd64.deb ...
Unpacking libwbclient0:amd64 (2:4.15.13+dfsg-0ubuntu1.14) ...
Selecting previously unselected package libavahi-common-data:amd64.
Preparing to unpack .../03-libavahi-common-data_0.8-5ubuntu5.5_amd64.deb ...
Unpacking libavahi-common-data:amd64 (0.8-5ubuntu5.5) ...
Selecting previously unselected package libavahi-common3:amd64.
Preparing to unpack .../04-libavahi-common3_0.8-5ubuntu5.5_amd64.deb ...
Unpacking libavahi-common3:amd64 (0.8-5ubuntu5.5) ...
Selecting previously unselected package libavahi-client3:amd64.
Preparing to unpack .../05-libavahi-client3_0.8-5ubuntu5.5_amd64.deb ...
Unpacking libavahi-client3:amd64 (0.8-5ubuntu5.5) ...
Selecting previously unselected package libcups2:amd64.
Preparing to unpack .../06-libcups2_2.4.1op1-1ubuntu4.23_amd64.deb ...
Unpacking libcups2:amd64 (2.4.1op1-1ubuntu4.23) ...
Selecting previously unselected package libtdb1:amd64.
Preparing to unpack .../07-libtdb1_1.4.5-2build1_amd64.deb ...
Unpacking libtdb1:amd64 (1.4.5-2build1) ...
Selecting previously unselected package libldb2:amd64.
Preparing to unpack .../08-libldb2_2%3a2.4.4-0ubuntu0.22.04.3_amd64.deb ...
Unpacking libldb2:amd64 (2:2.4.4-0ubuntu0.22.04.3) ...
Selecting previously unselected package python3-ldb.
Preparing to unpack .../09-python3-ldb_2%3a2.4.4-0ubuntu0.22.04.3_amd64.deb ...
Unpacking python3-ldb (2:2.4.4-0ubuntu0.22.04.3) ...
Selecting previously unselected package python3-talloc:amd64.
Preparing to unpack .../10-python3-talloc_2.3.3-2build1_amd64.deb ...
Unpacking python3-talloc:amd64 (2.3.3-2build1) ...
Selecting previously unselected package samba-libs:amd64.
Preparing to unpack .../11-samba-libs_2%3a4.15.13+dfsg-0ubuntu1.14_amd64.deb ...
Unpacking samba-libs:amd64 (2:4.15.13+dfsg-0ubuntu1.14) ...
Selecting previously unselected package libsmbclient:amd64.
Preparing to unpack .../12-libsmbclient_2%3a4.15.13+dfsg-0ubuntu1.14_amd64.deb ...
Unpacking libsmbclient:amd64 (2:4.15.13+dfsg-0ubuntu1.14) ...
Selecting previously unselected package libcrack2:amd64.
Preparing to unpack .../13-libcrack2_2.9.6-3.4build4_amd64.deb ...
Unpacking libcrack2:amd64 (2.9.6-3.4build4) ...
Selecting previously unselected package cracklib-runtime.
Preparing to unpack .../14-cracklib-runtime_2.9.6-3.4build4_amd64.deb ...
Unpacking cracklib-runtime (2.9.6-3.4build4) ...
Selecting previously unselected package libnfsidmap1:amd64.
Preparing to unpack .../15-libnfsidmap1_1%3a2.6.1-1ubuntu1.2_amd64.deb ...
Unpacking libnfsidmap1:amd64 (1:2.6.1-1ubuntu1.2) ...
Selecting previously unselected package libnl-route-3-200:amd64.
Preparing to unpack .../16-libnl-route-3-200_3.5.0-0.1_amd64.deb ...
Unpacking libnl-route-3-200:amd64 (3.5.0-0.1) ...
Selecting previously unselected package libpwquality-common.
Preparing to unpack .../17-libpwquality-common_1.4.4-1build2_all.deb ...
Unpacking libpwquality-common (1.4.4-1build2) ...
Selecting previously unselected package libpwquality1:amd64.
Preparing to unpack .../18-libpwquality1_1.4.4-1build2_amd64.deb ...
Unpacking libpwquality1:amd64 (1.4.4-1build2) ...
Selecting previously unselected package libpam-pwquality:amd64.
Preparing to unpack .../19-libpam-pwquality_1.4.4-1build2_amd64.deb ...
Unpacking libpam-pwquality:amd64 (1.4.4-1build2) ...
Preparing to unpack .../20-libsasl2-modules_2.1.27+dfsg2-3ubuntu1.4_amd64.deb ...
Unpacking libsasl2-modules:amd64 (2.1.27+dfsg2-3ubuntu1.4) over (2.1.27+dfsg2-3ubuntu1.2) ...
Selecting previously unselected package libsasl2-modules-gssapi-mit:amd64.
Preparing to unpack .../21-libsasl2-modules-gssapi-mit_2.1.27+dfsg2-3ubuntu1.4_amd64.deb...
Unpacking libsasl2-modules-gssapi-mit:amd64 (2.1.27+dfsg2-3ubuntu1.4) ...
Selecting previously unselected package wamerican.
Preparing to unpack .../22-wamerican_2020.12.07-2_all.deb ...
Unpacking wamerican (2020.12.07-2) ...
Selecting previously unselected package libbasicobjects0:amd64.
Preparing to unpack .../23-libbasicobjects0_0.6.2-1_amd64.deb ...
Unpacking libbasicobjects0:amd64 (0.6.2-1) ...
Selecting previously unselected package libc-ares2:amd64.
Preparing to unpack .../24-libc-ares2_1.18.1-1ubuntu0.22.04.4_amd64.deb ...
Unpacking libc-ares2:amd64 (1.18.1-1ubuntu0.22.04.4) ...
Selecting previously unselected package libcollection4:amd64.
Preparing to unpack .../25-libcollection4_0.6.2-1_amd64.deb ...
Unpacking libcollection4:amd64 (0.6.2-1) ...
Selecting previously unselected package libdhash1:amd64.
Preparing to unpack .../26-libdhash1_0.6.2-1_amd64.deb ...
Unpacking libdhash1:amd64 (0.6.2-1) ...
Selecting previously unselected package libpath-utils1:amd64.
Preparing to unpack .../27-libpath-utils1_0.6.2-1_amd64.deb ...
Unpacking libpath-utils1:amd64 (0.6.2-1) ...
Selecting previously unselected package libref-array1:amd64.
Preparing to unpack .../28-libref-array1_0.6.2-1_amd64.deb ...
Unpacking libref-array1:amd64 (0.6.2-1) ...
Selecting previously unselected package libini-config5:amd64.
Preparing to unpack .../29-libini-config5_0.6.2-1_amd64.deb ...
Unpacking libini-config5:amd64 (0.6.2-1) ...
Selecting previously unselected package libipa-hbac0.
Preparing to unpack .../30-libipa-hbac0_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking libipa-hbac0 (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package libnss-sss:amd64.
Preparing to unpack .../31-libnss-sss_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking libnss-sss:amd64 (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package libpam-sss:amd64.
Preparing to unpack .../32-libpam-sss_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking libpam-sss:amd64 (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package libsss-certmap0.
Preparing to unpack .../33-libsss-certmap0_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking libsss-certmap0 (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package libsss-idmap0.
Preparing to unpack .../34-libsss-idmap0_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking libsss-idmap0 (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package libsss-nss-idmap0.
Preparing to unpack .../35-libsss-nss-idmap0_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking libsss-nss-idmap0 (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package python3-sss.
Preparing to unpack .../36-python3-sss_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking python3-sss (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-common.
Preparing to unpack .../37-sssd-common_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-common (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-ad-common.
Preparing to unpack .../38-sssd-ad-common_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-ad-common (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-krb5-common.
Preparing to unpack .../39-sssd-krb5-common_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-krb5-common (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-ad.
Preparing to unpack .../40-sssd-ad_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-ad (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-ipa.
Preparing to unpack .../41-sssd-ipa_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-ipa (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-krb5.
Preparing to unpack .../42-sssd-krb5_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-krb5 (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-ldap.
Preparing to unpack .../43-sssd-ldap_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-ldap (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-proxy.
Preparing to unpack .../44-sssd-proxy_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-proxy (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd.
Preparing to unpack .../45-sssd_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-dbus.
Preparing to unpack .../46-sssd-dbus_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-dbus (2.6.3-1ubuntu3.10) ...
Selecting previously unselected package sssd-tools.
Preparing to unpack .../47-sssd-tools_2.6.3-1ubuntu3.10_amd64.deb ...
Unpacking sssd-tools (2.6.3-1ubuntu3.10) ...
Setting up libpwquality-common (1.4.4-1build2) ...
Setting up libpath-utils1:amd64 (0.6.2-1) ...
Setting up libnfsidmap1:amd64 (1:2.6.1-1ubuntu1.2) ...
Setting up libsss-idmap0 (2.6.3-1ubuntu3.10) ...
Setting up libbasicobjects0:amd64 (0.6.2-1) ...
Setting up libtdb1:amd64 (1.4.5-2build1) ...
Setting up libsasl2-modules:amd64 (2.1.27+dfsg2-3ubuntu1.4) ...
Setting up libc-ares2:amd64 (1.18.1-1ubuntu0.22.04.4) ...
Setting up libnl-route-3-200:amd64 (3.5.0-0.1) ...
Setting up libtalloc2:amd64 (2.3.3-2build1) ...
Setting up libdhash1:amd64 (0.6.2-1) ...
Setting up libtevent0:amd64 (0.11.0-1build1) ...
Setting up libavahi-common-data:amd64 (0.8-5ubuntu5.5) ...
Setting up wamerican (2020.12.07-2) ...
Setting up libcrack2:amd64 (2.9.6-3.4build4) ...
Setting up libcollection4:amd64 (0.6.2-1) ...
Setting up libipa-hbac0 (2.6.3-1ubuntu3.10) ...
Setting up libref-array1:amd64 (0.6.2-1) ...
Setting up libldb2:amd64 (2:2.4.4-0ubuntu0.22.04.3) ...
Setting up libsss-nss-idmap0 (2.6.3-1ubuntu3.10) ...
Setting up libsasl2-modules-gssapi-mit:amd64 (2.1.27+dfsg2-3ubuntu1.4) ...
Setting up libnss-sss:amd64 (2.6.3-1ubuntu3.10) ...
First installation detected...
Checking NSS setup...
Adding an entry for automount.
Setting up python3-talloc:amd64 (2.3.3-2build1) ...
Setting up libini-config5:amd64 (0.6.2-1) ...
Setting up libavahi-common3:amd64 (0.8-5ubuntu5.5) ...
Setting up python3-sss (2.6.3-1ubuntu3.10) ...
Setting up libwbclient0:amd64 (2:4.15.13+dfsg-0ubuntu1.14) ...
Setting up libsss-certmap0 (2.6.3-1ubuntu3.10) ...
Setting up cracklib-runtime (2.9.6-3.4build4) ...
Setting up libpwquality1:amd64 (1.4.4-1build2) ...
Setting up python3-ldb (2:2.4.4-0ubuntu0.22.04.3) ...
Setting up libavahi-client3:amd64 (0.8-5ubuntu5.5) ...
Setting up libpam-pwquality:amd64 (1.4.4-1build2) ...
Setting up libcups2:amd64 (2.4.1op1-1ubuntu4.23) ...
Setting up libpam-sss:amd64 (2.6.3-1ubuntu3.10) ...
Setting up samba-libs:amd64 (2:4.15.13+dfsg-0ubuntu1.14) ...
Setting up sssd-common (2.6.3-1ubuntu3.10) ...
Creating SSSD system user & group...
adduser: Warning: The home directory `/var/lib/sss' does not belong to the user you are currently creating.
Warning: found usr.sbin.sssd in /etc/apparmor.d/force-complain, forcing complain mode
Warning from /etc/apparmor.d/usr.sbin.sssd (/etc/apparmor.d/usr.sbin.sssd line 69): Caching disabled for: 'usr.sbin.sssd' due to force complain
Created symlink /etc/systemd/system/sssd.service.wants/sssd-autofs.socket → /lib/systemd/system/sssd-autofs.socket.
Created symlink /etc/systemd/system/sssd.service.wants/sssd-nss.socket → /lib/systemd/system/sssd-nss.socket.
Created symlink /etc/systemd/system/sssd.service.wants/sssd-pam-priv.socket → /lib/systemd/system/sssd-pam-priv.socket.
Created symlink /etc/systemd/system/sssd.service.wants/sssd-pam.socket → /lib/systemd/system/sssd-pam.socket.
Created symlink /etc/systemd/system/sssd.service.wants/sssd-ssh.socket → /lib/systemd/system/sssd-ssh.socket.
Created symlink /etc/systemd/system/sssd.service.wants/sssd-sudo.socket → /lib/systemd/system/sssd-sudo.socket.
Created symlink /etc/systemd/system/multi-user.target.wants/sssd.service → /lib/systemd/system/sssd.service.
sssd-autofs.service is a disabled or a static unit, not starting it.
sssd-nss.service is a disabled or a static unit, not starting it.
sssd-pam.service is a disabled or a static unit, not starting it.
sssd-ssh.service is a disabled or a static unit, not starting it.
sssd-sudo.service is a disabled or a static unit, not starting it.
Could not execute systemctl:  at /usr/bin/deb-systemd-invoke line 142.
Setting up sssd-proxy (2.6.3-1ubuntu3.10) ...
Setting up sssd-dbus (2.6.3-1ubuntu3.10) ...
sssd-ifp.service is a disabled or a static unit, not starting it.
Setting up sssd-ad-common (2.6.3-1ubuntu3.10) ...
Created symlink /etc/systemd/system/sssd.service.wants/sssd-pac.socket → /lib/systemd/system/sssd-pac.socket.
sssd-pac.service is a disabled or a static unit, not starting it.
Could not execute systemctl:  at /usr/bin/deb-systemd-invoke line 142.
Setting up sssd-krb5-common (2.6.3-1ubuntu3.10) ...
Setting up libsmbclient:amd64 (2:4.15.13+dfsg-0ubuntu1.14) ...
Setting up sssd-krb5 (2.6.3-1ubuntu3.10) ...
Setting up sssd-ldap (2.6.3-1ubuntu3.10) ...
Setting up sssd-ad (2.6.3-1ubuntu3.10) ...
Setting up sssd-tools (2.6.3-1ubuntu3.10) ...
Setting up sssd-ipa (2.6.3-1ubuntu3.10) ...
Setting up sssd (2.6.3-1ubuntu3.10) ...
Processing triggers for man-db (2.10.2-1) ...
Processing triggers for dbus (1.12.20-2ubuntu4.1) ...
Processing triggers for libc-bin (2.35-0ubuntu3.11) ...
Scanning processes...
Scanning linux images...

Running kernel seems to be up-to-date.

No services need to be restarted.

No containers need to be restarted.

No user sessions are running outdated binaries.

No VM guests are running outdated hypervisor (qemu) binaries on this host.
```

```
vagrant@ldap-client:~$ systemctl status sssd
○ sssd.service - System Security Services Daemon
     Loaded: loaded (/lib/systemd/system/sssd.service; enabled; vendor preset: enabled)
     Active: inactive (dead)
  Condition: start condition failed at Wed 2026-12-09 15:27:15 UTC; 16s ago
             ├─ ConditionPathExists=|/etc/sssd/sssd.conf was not met
             └─ ConditionDirectoryNotEmpty=|/etc/sssd/conf.d was not met

Dec 09 15:27:06 ldap-client systemd[1]: Condition check resulted in System Security Serv>
Dec 09 15:27:06 ldap-client systemd[1]: Condition check resulted in System Security Serv>
Dec 09 15:27:07 ldap-client systemd[1]: Condition check resulted in System Security Serv>
Dec 09 15:27:07 ldap-client systemd[1]: Condition check resulted in System Security Serv>
Dec 09 15:27:07 ldap-client systemd[1]: Condition check resulted in System Security Serv>
Dec 09 15:27:07 ldap-client systemd[1]: Condition check resulted in System Security Serv>
Dec 09 15:27:15 ldap-client systemd[1]: Condition check resulted in System Security Serv>
lines 1-14/14 (END)
```

```
vagrant@ldap-client:~$ sudo nano /etc/sssd/sssd.conf
vagrant@ldap-client:~$ sudo chmod 600 /etc/sssd/sssd.conf
vagrant@ldap-client:~$ sudo systemctl enable --now sssd
Synchronizing state of sssd.service with SysV service script with /lib/systemd/systemd-sysv-install.
Executing: /lib/systemd/systemd-sysv-install enable sssd
```

```
vagrant@ldap-client:~$ sudo systemctl status sssd
● sssd.service - System Security Services Daemon
     Loaded: loaded (/lib/systemd/system/sssd.service; enabled; vendor preset: enabled)
     Active: active (running) since Wed 2026-12-09 15:29:38 UTC; 13s ago
   Main PID: 4602 (sssd)
      Tasks: 4 (limit: 709)
     Memory: 43.0M
        CPU: 1.220s
     CGroup: /system.slice/sssd.service
             ├─4602 /usr/sbin/sssd -i --logger=files
             ├─4603 /usr/libexec/sssd/sssd_be --domain LDAP --uid 0 --gid 0 --logger=fil>
             ├─4604 /usr/libexec/sssd/sssd_nss --uid 0 --gid 0 --logger=files
             └─4605 /usr/libexec/sssd/sssd_pam --uid 0 --gid 0 --logger=files

Dec 09 15:29:37 ldap-client systemd[1]: Starting System Security Services Daemon...
Dec 09 15:29:37 ldap-client sssd[4602]: Starting up
Dec 09 15:29:37 ldap-client sssd_be[4603]: Starting up
Dec 09 15:29:38 ldap-client sssd_nss[4604]: Starting up
Dec 09 15:29:38 ldap-client sssd_pam[4605]: Starting up
Dec 09 15:29:38 ldap-client systemd[1]: Started System Security Services Daemon.
```

```
vagrant@ldap-client:~$ cat /etc/sssd/sssd.conf
cat: /etc/sssd/sssd.conf: Permission denied
```

```
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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
ldap_group_search_base = ou=groups,dc=example,dc=com

ldap_schema = rfc2307
ldap_id_mapping = False

cache_credentials = True
enumerate = True
```

```
vagrant@ldap-client:~$ sudo nano /etc/sssd/sssd.conf
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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

```
vagrant@ldap-client:~$ sudo systemctl restart sssd
vagrant@ldap-client:~$ getent passwd alice
vagrant@ldap-client:~$ getent passwd bob
vagrant@ldap-client:~$ getent group IT_Admins
IT_Admins:*:5001:
```

```
vagrant@ldap-client:~$ getent group Staff
Staff:*:5002:carol,dave,eve,frank
```

```
vagrant@ldap-client:~$ getent group Managers
Managers:*:5003:grace,henry
```

```
vagrant@ldap-client:~$ sudo ldapsearch -x \
-H ldap://192.168.33.253 \
-b "uid=alice,ou=people,dc=example,dc=com" \
-s base "(objectClass=*)" \
dn objectClass uid uidNumber gidNumber homeDirectory loginShell
# extended LDIF
#
# LDAPv3
# base <uid=alice,ou=people,dc=example,dc=com> with scope baseObject
# filter: (objectClass=*)
# requesting: dn objectClass uid uidNumber gidNumber homeDirectory loginShell
#

# alice, people, example.com
dn: uid=alice,ou=people,dc=example,dc=com
objectClass: inetOrgPerson
objectClass: extensibleObject
uid: alice
uidNumber: 10001
gidNumber: 5001
homeDirectory: /home/alice
loginShell: /bin/bash

# search result
search: 2
result: 0 Success

# numResponses: 2
# numEntries: 1
```

```
vagrant@ldap-client:~$ sudo ldapsearch -x \
-H ldap://192.168.33.253 \
-b "uid=bob,ou=people,dc=example,dc=com" \
-s base "(objectClass=*)" \
dn objectClass uid uidNumber gidNumber homeDirectory loginShell
# extended LDIF
#
# LDAPv3
# base <uid=bob,ou=people,dc=example,dc=com> with scope baseObject
# filter: (objectClass=*)
# requesting: dn objectClass uid uidNumber gidNumber homeDirectory loginShell
#

# bob, people, example.com
dn: uid=bob,ou=people,dc=example,dc=com
objectClass: inetOrgPerson
objectClass: extensibleObject
uid: bob
uidNumber: 10002
gidNumber: 5001
homeDirectory: /home/bob
loginShell: /bin/bash

# search result
search: 2
result: 0 Success

# numResponses: 2
# numEntries: 1
```

```
vagrant@ldap-client:~$ getent passwd alice
vagrant@ldap-client:~$ sudo sss_cache -E
sudo systemctl restart sssd
```

```
vagrant@ldap-client:~$ getent passwd alice
alice:*:10001:5001:alice doe:/home/alice:/bin/bash
```

```
vagrant@ldap-client:~$ getent passwd bob
bob:*:10002:5001:bob doe:/home/bob:/bin/bash
```

```
vagrant@ldap-client:~$ getent passwd carol
carol:*:10003:5002:carol doe:/home/carol:/bin/bash
```

```
vagrant@ldap-client:~$ getent passwd dave
dave:*:10004:5002:dave doe:/home/dave:/bin/bash
```

```
vagrant@ldap-client:~$ getent passwd eve
eve:*:10005:5002:eve doe:/home/eve:/bin/bash
```

```
vagrant@ldap-client:~$ getent passwd frank
frank:*:10006:5002:frank doe:/home/frank:/bin/bash
```

```
vagrant@ldap-client:~$ getent passwd grace
grace:*:10007:5003:grace doe:/home/grace:/bin/bash
```

```
vagrant@ldap-client:~$ getent passwd henry
henry:*:10008:5003:henry doe:/home/henry:/bin/bash
```

```
vagrant@ldap-client:~$ getent group IT_Admins
IT_Admins:*:5001:alice,bob
```

```
vagrant@ldap-client:~$ getent group Staff
Staff:*:5002:carol,dave,eve,frank
```

```
vagrant@ldap-client:~$ getent group Managers
Managers:*:5003:grace,henry
```

```
vagrant@ldap-client:~$ sudo grep -E '^(passwd|group|shadow):' /etc/nsswitch.conf
passwd:         files systemd sss
group:          files systemd sss
shadow:         files sss
```

```
vagrant@ldap-client:~$ grep -n 'pam_sss.so' /etc/pam.d/common-auth
18:auth [success=1 default=ignore]      pam_sss.so use_first_pass
```

```
vagrant@ldap-client:~$ grep -n 'pam_sss.so\|pam_mkhomedir.so' /etc/pam.d/common-session
29:session      optional                        pam_sss.so
```

```
vagrant@ldap-client:~$ sudo pam-auth-update
vagrant@ldap-client:~$ grep -n pam_mkhomedir.so /etc/pam.d/common-session
31:session      optional                        pam_mkhomedir.so umask=0027
```

```
vagrant@ldap-client:~$ sudo ldapwhoami -x -H ldap://192.168.33.253 \
-D "uid=alice,ou=people,dc=example,dc=com" -W
Enter LDAP Password:
dn:uid=alice,ou=people,dc=example,dc=com
```

```
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
```

```
vagrant@ldap-client:~$ sudo sssctl user-checks alice -a auth -s su
user: alice
action: auth
service: su

SSSD nss user lookup result:
 - user name: alice
 - user id: 10001
 - group id: 5001
 - gecos: alice doe
 - home directory: /home/alice
 - shell: /bin/bash

SSSD InfoPipe user lookup result:
 - name: alice
 - uidNumber: 10001
 - gidNumber: 5001
 - gecos: alice doe
 - homeDirectory: /home/alice
 - loginShell: /bin/bash

testing pam_authenticate

pam_authenticate for user [alice]: Success

PAM Environment:
 - no env -
```

```
vagrant@ldap-client:~$ sudo sssctl config-check
Issues identified by validators: 0

Messages generated during configuration merging: 0

Used configuration snippet files: 0
```

```
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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

```
vagrant@ldap-client:~$ sudo tail -n 50 /var/log/sssd/sssd_pam.log
   *  (2026-12-09 16:02:45): [pam] [pam_print_data] (0x0100): [CID#2] ruser: vagrant
   *  (2026-12-09 16:02:45): [pam] [pam_print_data] (0x0100): [CID#2] rhost: not set
   *  (2026-12-09 16:02:45): [pam] [pam_print_data] (0x0100): [CID#2] authtok type: 1 (Password)
   *  (2026-12-09 16:02:45): [pam] [pam_print_data] (0x0100): [CID#2] newauthtok type: 0(No authentication token available)
   *  (2026-12-09 16:02:45): [pam] [pam_print_data] (0x0100): [CID#2] priv: 0
   *  (2026-12-09 16:02:45): [pam] [pam_print_data] (0x0100): [CID#2] cli_pid: 4739
   *  (2026-12-09 16:02:45): [pam] [pam_print_data] (0x0100): [CID#2] logon name: alice
   *  (2026-12-09 16:02:45): [pam] [pam_print_data] (0x0100): [CID#2] flags: 1
   *  (2026-12-09 16:02:45): [pam] [cache_req_set_plugin] (0x2000): [CID#2] CR #2: Setting "Initgroups by name" plugin
   *  (2026-12-09 16:02:45): [pam] [cache_req_send] (0x0400): [CID#2] CR #2: REQ_TRACE: New request [CID #2] 'Initgroups by name'
   *  (2026-12-09 16:02:45): [pam] [cache_req_process_input] (0x0400): [CID#2] CR #2: Parsing input name [alice]
   *  (2026-12-09 16:02:45): [pam] [sss_parse_name_for_domains] (0x0200): [CID#2] name 'alice' matched without domain, user is alice
   *  (2026-12-09 16:02:45): [pam] [cache_req_set_name] (0x0400): [CID#2] CR #2: Settingname [alice]
   *  (2026-12-09 16:02:45): [pam] [cache_req_select_domains] (0x0400): [CID#2] CR #2: Performing a multi-domain search
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_domains] (0x0400): [CID#2] CR #2: Search will check the cache and bypass the data provider
   *  (2026-12-09 16:02:45): [pam] [cache_req_validate_domain_type] (0x2000): [CID#2] Request type POSIX-only for domain LDAP type POSIX is valid
   *  (2026-12-09 16:02:45): [pam] [cache_req_set_domain] (0x0400): [CID#2] CR #2: Usingdomain [LDAP]
   *  (2026-12-09 16:02:45): [pam] [cache_req_prepare_domain_data] (0x0400): [CID#2] CR #2: Preparing input data for domain [LDAP] rules
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_send] (0x0400): [CID#2] CR #2: Looking up alice@ldap
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_ncache] (0x0400): [CID#2] CR #2: Checking negative cache for [alice@ldap]
   *  (2026-12-09 16:02:45): [pam] [sss_ncache_check_str] (0x2000): [CID#2] Checking negative cache for [NCE/USER/LDAP/alice@ldap]
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_ncache] (0x0400): [CID#2] CR #2: [alice@ldap] is not present in negative cache
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_cache] (0x0400): [CID#2] CR #2: Looking up [alice@ldap] in cache
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_send] (0x0400): [CID#2] CR #2: Returning [alice@ldap] from cache
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_ncache_filter] (0x0400): [CID#2] CR#2: This request type does not support filtering result by negative cache
   *  (2026-12-09 16:02:45): [pam] [cache_req_create_and_add_result] (0x0400): [CID#2] CR #2: Found 2 entries in domain LDAP
   *  (2026-12-09 16:02:45): [pam] [cache_req_done] (0x0400): [CID#2] CR #2: Finished: Success
   *  (2026-12-09 16:02:45): [pam] [pam_check_user_search_next] (0x4000): [CID#2] PAM initgroups scheme [no_session].
   *  (2026-12-09 16:02:45): [pam] [pam_check_user_search_next] (0x4000): [CID#2] Found no session for uid 10001.
   *  (2026-12-09 16:02:45): [pam] [pam_initgr_check_timeout] (0x4000): [CID#2] User [alice] not found in PAM cache.
   *  (2026-12-09 16:02:45): [pam] [cache_req_set_plugin] (0x2000): [CID#2] CR #3: Setting "Initgroups by name" plugin
   *  (2026-12-09 16:02:45): [pam] [cache_req_send] (0x0400): [CID#2] CR #3: REQ_TRACE: New request [CID #2] 'Initgroups by name'
   *  (2026-12-09 16:02:45): [pam] [cache_req_process_input] (0x0400): [CID#2] CR #3: Parsing input name [alice]
   *  (2026-12-09 16:02:45): [pam] [sss_parse_name_for_domains] (0x0200): [CID#2] name 'alice' matched without domain, user is alice
   *  (2026-12-09 16:02:45): [pam] [cache_req_set_name] (0x0400): [CID#2] CR #3: Settingname [alice]
   *  (2026-12-09 16:02:45): [pam] [cache_req_select_domains] (0x0400): [CID#2] CR #3: Performing a multi-domain search
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_domains] (0x0400): [CID#2] CR #3: Search will bypass the cache and check the data provider
   *  (2026-12-09 16:02:45): [pam] [cache_req_validate_domain_type] (0x2000): [CID#2] Request type POSIX-only for domain LDAP type POSIX is valid
   *  (2026-12-09 16:02:45): [pam] [cache_req_set_domain] (0x0400): [CID#2] CR #3: Usingdomain [LDAP]
   *  (2026-12-09 16:02:45): [pam] [cache_req_prepare_domain_data] (0x0400): [CID#2] CR #3: Preparing input data for domain [LDAP] rules
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_send] (0x0400): [CID#2] CR #3: Looking up alice@ldap
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_ncache] (0x0400): [CID#2] CR #3: Checking negative cache for [alice@ldap]
   *  (2026-12-09 16:02:45): [pam] [sss_ncache_check_str] (0x2000): [CID#2] Checking negative cache for [NCE/USER/LDAP/alice@ldap]
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_ncache] (0x0400): [CID#2] CR #3: [alice@ldap] is not present in negative cache
   *  (2026-12-09 16:02:45): [pam] [cache_req_search_dp] (0x0400): [CID#2] CR #3: Looking up [alice@ldap] in data provider
   *  (2026-12-09 16:02:45): [pam] [sss_dp_get_account_send] (0x0400): [CID#2] Creating request for [LDAP][0x3][BE_REQ_INITGROUPS][name=alice@ldap:-]
   *  (2026-12-09 16:02:45): [pam] [cache_req_common_process_dp_reply] (0x0040): [CID#2]CR #3: Could not get account info [1432158212]: SSSD is offline
********************** BACKTRACE DUMP ENDS HERE *********************************

(2026-12-09 16:02:53): [pam] [cache_req_common_process_dp_reply] (0x0040): [CID#3] CR #5: Could not get account info [1432158212]: SSSD is offline
```

```
vagrant@ldap-client:~$ sudo tail -n 50 /var/log/auth.log
Dec  9 15:50:07 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/ldapsearch -x -H ldap://192.168.33.253 -b uid=alice,ou=people,dc=example,dc=com -s base (objectClass=*) dn objectClass uid uidNumber gidNumber homeDirectory loginShell
Dec  9 15:50:07 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 15:50:07 vagrant ldapsearch: DIGEST-MD5 common mech free
Dec  9 15:50:07 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 15:50:26 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/ldapsearch -x -H ldap://192.168.33.253 -b uid=bob,ou=people,dc=example,dc=com -s base (objectClass=*) dn objectClass uid uidNumber gidNumber homeDirectory loginShell
Dec  9 15:50:26 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 15:50:26 vagrant ldapsearch: DIGEST-MD5 common mech free
Dec  9 15:50:26 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 15:56:16 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/sbin/sss_cache -E
Dec  9 15:56:16 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 15:56:18 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 15:56:18 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/systemctl restart sssd
Dec  9 15:56:18 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 15:56:20 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 15:58:32 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/grep -E ^(passwd|group|shadow): /etc/nsswitch.conf
Dec  9 15:58:32 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 15:58:32 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 15:59:48 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/sbin/pam-auth-update
Dec  9 15:59:48 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 16:00:51 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 16:01:58 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/ldapwhoami -x -H ldap://192.168.33.253 -D uid=alice,ou=people,dc=example,dc=com -W
Dec  9 16:01:58 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 16:02:10 vagrant ldapwhoami: DIGEST-MD5 common mech free
Dec  9 16:02:10 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 16:02:30 vagrant su: pam_unix(su-l:auth): authentication failure; logname=vagrantuid=1000 euid=0 tty=/dev/pts/0 ruser=vagrant rhost=  user=alice
Dec  9 16:02:30 vagrant su: pam_sss(su-l:auth): authentication failure; logname=vagrant uid=1000 euid=0 tty=/dev/pts/0 ruser=vagrant rhost= user=alice
Dec  9 16:02:30 vagrant su: pam_sss(su-l:auth): received for user alice: 6 (Permission denied)
Dec  9 16:02:32 vagrant su: FAILED SU (to alice) vagrant on pts/0
Dec  9 16:02:45 vagrant su: pam_unix(su-l:auth): authentication failure; logname=vagrantuid=1000 euid=0 tty=/dev/pts/0 ruser=vagrant rhost=  user=alice
Dec  9 16:02:45 vagrant su: pam_sss(su-l:auth): authentication failure; logname=vagrant uid=1000 euid=0 tty=/dev/pts/0 ruser=vagrant rhost= user=alice
Dec  9 16:02:45 vagrant su: pam_sss(su-l:auth): received for user alice: 6 (Permission denied)
Dec  9 16:02:47 vagrant su: FAILED SU (to alice) vagrant on pts/0
Dec  9 16:02:53 vagrant su: pam_unix(su-l:auth): authentication failure; logname=vagrantuid=1000 euid=0 tty=/dev/pts/0 ruser=vagrant rhost=  user=alice
Dec  9 16:02:53 vagrant su: pam_sss(su-l:auth): authentication failure; logname=vagrant uid=1000 euid=0 tty=/dev/pts/0 ruser=vagrant rhost= user=alice
Dec  9 16:02:53 vagrant su: pam_sss(su-l:auth): received for user alice: 6 (Permission denied)
Dec  9 16:02:55 vagrant su: FAILED SU (to alice) vagrant on pts/0
Dec  9 16:03:34 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/sbin/sssctl user-checks alice -a auth -s su
Dec  9 16:03:34 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 16:03:35 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 16:03:49 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/sbin/sssctl config-check
Dec  9 16:03:49 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 16:03:49 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 16:03:56 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/cat /etc/sssd/sssd.conf
Dec  9 16:03:56 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 16:03:56 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 16:04:04 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/tail -n 50 /var/log/sssd/sssd_pam.log
Dec  9 16:04:04 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
Dec  9 16:04:04 vagrant sudo: pam_unix(sudo:session): session closed for user root
Dec  9 16:04:10 vagrant sudo:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/tail -n 50 /var/log/auth.log
Dec  9 16:04:10 vagrant sudo: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
```

```
vagrant@ldap-client:~$ cat /etc/pam.d/common-auth
#
# /etc/pam.d/common-auth - authentication settings common to all services
#
# This file is included from other service-specific PAM config files,
# and should contain a list of the authentication modules that define
# the central authentication scheme for use on the system
# (e.g., /etc/shadow, LDAP, Kerberos, etc.).  The default is to use the
# traditional Unix authentication mechanisms.
#
# As of pam 1.0.1-6, this file is managed by pam-auth-update by default.
# To take advantage of this, it is recommended that you configure any
# local modules either before or after the default block, and use
# pam-auth-update to manage selection of other modules.  See
# pam-auth-update(8) for details.

# here are the per-package modules (the "Primary" block)
auth    [success=2 default=ignore]      pam_unix.so nullok
auth    [success=1 default=ignore]      pam_sss.so use_first_pass
# here's the fallback if no module succeeds
auth    requisite                       pam_deny.so
# prime the stack with a positive return value if there isn't one already;
# this avoids us returning an error just because nothing sets a success code
# since the modules above will each just jump around
auth    required                        pam_permit.so
# and here are more per-package modules (the "Additional" block)
auth    optional                        pam_cap.so
# end of pam-auth-update config
```

```
vagrant@ldap-client:~$ sudo sssctl domain-status LDAP
Online status: Online

Active servers:
LDAP: 192.168.33.253

Discovered LDAP servers:
- 192.168.33.253
```

```
vagrant@ldap-client:~$ sudo tail -n 60 /var/log/sssd/sssd_LDAP.log
   *  (2026-12-09 16:02:30): [be[LDAP]] [sysdb_set_entry_attr] (0x0200): [RID#3] Entry [name=alice@ldap,cn=users,cn=LDAP,cn=sysdb] has set [ts_cache] attrs.
   *  (2026-12-09 16:02:30): [be[LDAP]] [dp_get_account_info_initgroups_resolv_done] (0x0400): [RID#3] Ordering NSS responder to update memory cache
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_process_result] (0x2000): Trace: sh[0x563b5e9a6d90], connected[1], ops[(nil)], ldap[0x563b5e9d3950]
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_process_result] (0x2000): Trace: end of ldap_result list
   *  (2026-12-09 16:02:30): [be[LDAP]] [dp_req_reply_std] (0x1000): [RID#3] DP Request [Initgroups #3]: Returning [Success]: 0,0,Success
   *  (2026-12-09 16:02:30): [be[LDAP]] [dp_pam_handler_send] (0x0100): Got request withthe following data
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): command: SSS_PAM_AUTHENTICATE
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): domain: LDAP
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): user: alice@ldap
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): service: su-l
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): tty: /dev/pts/0
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): ruser: vagrant
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): rhost:
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): authtok type: 1 (Password)
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): newauthtok type: 0 (No authentication token available)
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): priv: 0
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): cli_pid: 4738
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): logon name: not set
   *  (2026-12-09 16:02:30): [be[LDAP]] [pam_print_data] (0x0100): flags: 0
   *  (2026-12-09 16:02:30): [be[LDAP]] [dp_attach_req] (0x0400): [RID#4] DP Request [PAM Authenticate #4]: REQ_TRACE: New request. [sssd.pam CID #1] Flags [0000].
   *  (2026-12-09 16:02:30): [be[LDAP]] [dp_attach_req] (0x0400): [RID#4] Number of active DP request: 1
   *  (2026-12-09 16:02:30): [be[LDAP]] [sss_domain_get_state] (0x1000): [RID#4] Domain LDAP is Active
   *  (2026-12-09 16:02:30): [be[LDAP]] [find_password_expiration_attributes] (0x4000): [RID#4] No password policy requested.
   *  (2026-12-09 16:02:30): [be[LDAP]] [fo_resolve_service_send] (0x0100): [RID#4] Trying to resolve service 'LDAP'
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_server_status] (0x1000): [RID#4] Status of server '192.168.33.253' is 'working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_port_status] (0x1000): [RID#4] Port status of port 389 for server '192.168.33.253' is 'working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [fo_resolve_service_activate_timeout] (0x2000): [RID#4] Resolve timeout [dns_resolver_timeout] set to 6 seconds
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_server_status] (0x1000): [RID#4] Status of server '192.168.33.253' is 'working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [be_resolve_server_process] (0x1000): [RID#4] Saving the first resolved server
   *  (2026-12-09 16:02:30): [be[LDAP]] [be_resolve_server_process] (0x0200): [RID#4] Found address for server 192.168.33.253: [192.168.33.253] TTL 7200
   *  (2026-12-09 16:02:30): [be[LDAP]] [sssd_async_socket_init_send] (0x4000): [RID#4] Using file descriptor [23] for the connection.
   *  (2026-12-09 16:02:30): [be[LDAP]] [sssd_async_socket_init_send] (0x0400): [RID#4] Setting 6 seconds timeout [ldap_network_timeout] for connecting
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_ldap_connect_callback_add] (0x4000): [RID#4] New connection to [ldap://192.168.33.253:389/??base] with fd [23]
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_sys_connect_done] (0x0100): [RID#4] Executing START TLS
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_op_add] (0x2000): [RID#4] New operation 1 timeout 8
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_process_result] (0x2000): Trace: sh[0x563b5ea12810], connected[1], ops[0x563b5ea100c0], ldap[0x563b5ea0fbe0]
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_process_message] (0x4000): [RID#4] Messagetype: [LDAP_RES_EXTENDED]
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_connect_done] (0x0080): [RID#4] START TLS result: Protocol error(2), unsupported extended operation
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_connect_done] (0x0080): [RID#4] ldap_install_tls failed: [Timed out] [unsupported extended operation]
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_op_destructor] (0x2000): [RID#4] Operation1 finished
   *  (2026-12-09 16:02:30): [be[LDAP]] [sdap_handle_release] (0x2000): [RID#4] Trace: sh[0x563b5ea12810], connected[1], ops[(nil)], ldap[0x563b5ea0fbe0], destructor_lock[0], release_memory[0]
   *  (2026-12-09 16:02:30): [be[LDAP]] [remove_connection_callback] (0x4000): [RID#4] Successfully removed connection callback.
   *  (2026-12-09 16:02:30): [be[LDAP]] [_be_fo_set_port_status] (0x8000): [RID#4] Setting status: PORT_NOT_WORKING. Called from: ../src/providers/ldap/sdap_async_connection.c: sdap_cli_connect_done: 1633
   *  (2026-12-09 16:02:30): [be[LDAP]] [fo_set_port_status] (0x0100): [RID#4] Marking port 389 of server '192.168.33.253' as 'not working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [fo_set_port_status] (0x0400): [RID#4] Marking port 389 of duplicate server '192.168.33.253' as 'not working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [fo_resolve_service_send] (0x0100): [RID#4] Trying to resolve service 'LDAP'
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_server_status] (0x1000): [RID#4] Status of server '192.168.33.253' is 'working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_port_status] (0x1000): [RID#4] Port status of port 389 for server '192.168.33.253' is 'not working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_port_status] (0x0080): [RID#4] SSSD is unable to complete the full connection request, this internal status does not necessarily indicate network port issues.
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_server_status] (0x1000): [RID#4] Status of server '192.168.33.253' is 'working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_port_status] (0x1000): [RID#4] Port status of port 389 for server '192.168.33.253' is 'not working'
   *  (2026-12-09 16:02:30): [be[LDAP]] [get_port_status] (0x0080): [RID#4] SSSD is unable to complete the full connection request, this internal status does not necessarily indicate network port issues.
   *  (2026-12-09 16:02:30): [be[LDAP]] [fo_resolve_service_send] (0x0020): [RID#4] No available servers for service 'LDAP'
********************** BACKTRACE DUMP ENDS HERE *********************************

(2026-12-09 16:02:45): [be[LDAP]] [sbus_issue_request_done] (0x0040): sssd.dataprovider.getAccountInfo: Error [1432158212]: SSSD is offline
(2026-12-09 16:02:45): [be[LDAP]] [fo_resolve_service_send] (0x0020): [RID#6] No available servers for service 'LDAP'
   *  ... skipping repetitive backtrace ...
(2026-12-09 16:02:53): [be[LDAP]] [sbus_issue_request_done] (0x0040): sssd.dataprovider.getAccountInfo: Error [1432158212]: SSSD is offline
(2026-12-09 16:02:53): [be[LDAP]] [fo_resolve_service_send] (0x0020): [RID#8] No available servers for service 'LDAP'
```

```
vagrant@ldap-client:~$ sudo journalctl -u sssd --since "10 minutes ago" --no-pager
Dec 09 16:02:30 ldap-client sssd_be[4682]: Could not start TLS encryption. unsupported extended operation
Dec 09 16:03:40 ldap-client sssd_be[4682]: Backend is online
```

```
vagrant@ldap-client:~$ ldapsearch -x -H ldap://192.168.33.253 \
-b "dc=example,dc=com" \
-s base "(objectClass=*)" dn
# extended LDIF
#
# LDAPv3
# base <dc=example,dc=com> with scope baseObject
# filter: (objectClass=*)
# requesting: dn
#

# example.com
dn: dc=example,dc=com

# search result
search: 2
result: 0 Success

# numResponses: 2
# numEntries: 1
```

```
vagrant@ldap-client:~$ lsb_release -a
No LSB modules are available.
Distributor ID: Ubuntu
Description:    Ubuntu 22.04.5 LTS
Release:        22.04
Codename:       jammy
```

```
vagrant@ldap-client:~$ sssd --version
2.6.3
```

```
vagrant@ldap-client:~$ apt-cache policy sssd-ldap
sssd-ldap:
  Installed: 2.6.3-1ubuntu3.10
  Candidate: 2.6.3-1ubuntu3.10
  Version table:
 *** 2.6.3-1ubuntu3.10 500
        500 http://archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages
        500 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages
        100 /var/lib/dpkg/status
     2.6.3-1ubuntu3 500
        500 http://archive.ubuntu.com/ubuntu jammy/main amd64 Packages
```

```
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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

```
vagrant@ldap-client:~$ man sssd-ldap
```

```
vagrant@ldap-client:~$ sudo grep -iE 'ldap_uri|ldap_id_use_start_tls|ldap_tls|ldap_auth'/etc/sssd/sssd.conf
ldap_uri = ldap://192.168.33.253
```

```
vagrant@ldap-client:~$ sudo journalctl -u sssd --since "15 minutes ago" --no-pager
Dec 09 16:02:30 ldap-client sssd_be[4682]: Could not start TLS encryption. unsupported extended operation
```

```
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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

ldap_id_use_start_tls = false
```

```
vagrant@ldap-client:~$ sudo chmod 600 /etc/sssd/sssd.conf
sudo systemctl restart sssd
sudo systemctl restart nscd 2>/dev/null || true
```

```
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
vagrant@ldap-client:~$ sudo systemctl restart sssd
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
```

```
vagrant@ldap-client:~$ ldapwhoami -x -H ldap://192.168.33.253 \
-D "uid=alice,ou=people,dc=example,dc=com" -W
Enter LDAP Password:
ldap_bind: Invalid credentials (49)
```

```
vagrant@ldap-client:~$ ldapwhoami -x -H ldap://192.168.33.253 \
-D "uid=alice,ou=people,dc=example,dc=com" -W
Enter LDAP Password:
dn:uid=alice,ou=people,dc=example,dc=com
```

```
vagrant@ldap-client:~$ sudo sss_cache -E
sudo systemctl restart sssd
```

```
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
```

```
vagrant@ldap-client:~$ sudo sssctl user-checks alice -a auth -s su
user: alice
action: auth
service: su

SSSD nss user lookup result:
 - user name: alice
 - user id: 10001
 - group id: 5001
 - gecos: alice doe
 - home directory: /home/alice
 - shell: /bin/bash

SSSD InfoPipe user lookup result:
 - name: alice
 - uidNumber: 10001
 - gidNumber: 5001
 - gecos: alice doe
 - homeDirectory: /home/alice
 - loginShell: /bin/bash

testing pam_authenticate

pam_authenticate for user [alice]: Success

PAM Environment:
 - no env -
```

```
vagrant@ldap-client:~$ sudo pam-auth-update --package
vagrant@ldap-client:~$ grep -nE 'pam_sss|pam_unix|pam_mkhomedir' /etc/pam.d/su
vagrant@ldap-client:~$ cat /etc/pam.d/su
#
# The PAM configuration file for the Shadow `su' service
#

# This allows root to su without passwords (normal operation)
auth       sufficient pam_rootok.so

# Uncomment this to force users to be a member of group wheel
# before they can use `su'. You can also add "group=foo"
# to the end of this line if you want to use a group other
# than the default "wheel" (but this may have side effect of
# denying "root" user, unless she's a member of "foo" or explicitly
# permitted earlier by e.g. "sufficient pam_rootok.so").
# (Replaces the `SU_WHEEL_ONLY' option from login.defs)
# auth       required   pam_wheel.so

# Uncomment this if you want wheel members to be able to
# su without a password.
# auth       sufficient pam_wheel.so trust

# Uncomment this if you want members of a specific group to not
# be allowed to use su at all.
# auth       required   pam_wheel.so deny group=nosu

# Uncomment and edit /etc/security/time.conf if you need to set
# time restrainst on su usage.
# (Replaces the `PORTTIME_CHECKS_ENAB' option from login.defs
# as well as /etc/porttime)
# account    requisite  pam_time.so

# This module parses environment configuration file(s)
# and also allows you to use an extended config
# file /etc/security/pam_env.conf.
#
# parsing /etc/environment needs "readenv=1"
session       required   pam_env.so readenv=1
# locale variables are also kept into /etc/default/locale in etch
# reading this file *in addition to /etc/environment* does not hurt
session       required   pam_env.so readenv=1 envfile=/etc/default/locale

# Defines the MAIL environment variable
# However, userdel also needs MAIL_DIR and MAIL_FILE variables
# in /etc/login.defs to make sure that removing a user
# also removes the user's mail spool file.
# See comments in /etc/login.defs
#
# "nopen" stands to avoid reporting new mail when su'ing to another user
session    optional   pam_mail.so nopen

# Sets up user limits according to /etc/security/limits.conf
# (Replaces the use of /etc/limits in old login)
session    required   pam_limits.so

# The standard Unix authentication modules, used with
# NIS (man nsswitch) as well as normal /etc/passwd and
# /etc/shadow entries.
@include common-auth
@include common-account
@include common-session
```

```
vagrant@ldap-client:~$ cat /etc/pam.d/common-auth
#
# /etc/pam.d/common-auth - authentication settings common to all services
#
# This file is included from other service-specific PAM config files,
# and should contain a list of the authentication modules that define
# the central authentication scheme for use on the system
# (e.g., /etc/shadow, LDAP, Kerberos, etc.).  The default is to use the
# traditional Unix authentication mechanisms.
#
# As of pam 1.0.1-6, this file is managed by pam-auth-update by default.
# To take advantage of this, it is recommended that you configure any
# local modules either before or after the default block, and use
# pam-auth-update to manage selection of other modules.  See
# pam-auth-update(8) for details.

# here are the per-package modules (the "Primary" block)
auth    [success=2 default=ignore]      pam_unix.so nullok
auth    [success=1 default=ignore]      pam_sss.so use_first_pass
# here's the fallback if no module succeeds
auth    requisite                       pam_deny.so
# prime the stack with a positive return value if there isn't one already;
# this avoids us returning an error just because nothing sets a success code
# since the modules above will each just jump around
auth    required                        pam_permit.so
# and here are more per-package modules (the "Additional" block)
auth    optional                        pam_cap.so
# end of pam-auth-update config
```

```
vagrant@ldap-client:~$ cat /etc/pam.d/common-session
#
# /etc/pam.d/common-session - session-related modules common to all services
#
# This file is included from other service-specific PAM config files,
# and should contain a list of modules that define tasks to be performed
# at the start and end of interactive sessions.
#
# As of pam 1.0.1-6, this file is managed by pam-auth-update by default.
# To take advantage of this, it is recommended that you configure any
# local modules either before or after the default block, and use
# pam-auth-update to manage selection of other modules.  See
# pam-auth-update(8) for details.

# here are the per-package modules (the "Primary" block)
session [default=1]                     pam_permit.so
# here's the fallback if no module succeeds
session requisite                       pam_deny.so
# prime the stack with a positive return value if there isn't one already;
# this avoids us returning an error just because nothing sets a success code
# since the modules above will each just jump around
session required                        pam_permit.so
# The pam_umask module will set the umask according to the system default in
# /etc/login.defs and user settings, solving the problem of different
# umask settings with different shells, display managers, remote sessions etc.
# See "man pam_umask".
session optional                        pam_umask.so
# and here are more per-package modules (the "Additional" block)
session required        pam_unix.so
session optional                        pam_sss.so
session optional        pam_systemd.so
session optional                        pam_mkhomedir.so umask=0027
# end of pam-auth-update config
```

```
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
```

```
vagrant@ldap-client:~$ sudo journalctl --since "2 minutes ago" | grep -Ei 'su|pam|sss|alice'
Dec 09 16:36:09 ldap-client su[4932]: pam_unix(su-l:auth): authentication failure; logname=vagrant uid=1000 euid=0 tty=/dev/pts/0 ruser=vagrant rhost=  user=alice
Dec 09 16:36:22 ldap-client su[4932]: pam_sss(su-l:auth): authentication failure; logname=vagrant uid=1000 euid=0 tty=/dev/pts/0 ruser=vagrant rhost= user=alice
Dec 09 16:36:22 ldap-client su[4932]: pam_sss(su-l:auth): received for user alice: 6 (Permission denied)
Dec 09 16:36:24 ldap-client su[4932]: FAILED SU (to alice) vagrant on pts/0
Dec 09 16:36:26 ldap-client sudo[4933]:  vagrant : TTY=pts/0 ; PWD=/home/vagrant ; USER=root ; COMMAND=/usr/bin/journalctl --since '2 minutes ago'
Dec 09 16:36:26 ldap-client sudo[4933]: pam_unix(sudo:session): session opened for user root(uid=0) by vagrant(uid=1000)
```

```
vagrant@ldap-client:~$ sudo sssctl user-checks alice -a auth -s su-l
user: alice
action: auth
service: su-l

SSSD nss user lookup result:
 - user name: alice
 - user id: 10001
 - group id: 5001
 - gecos: alice doe
 - home directory: /home/alice
 - shell: /bin/bash

SSSD InfoPipe user lookup result:
 - name: alice
 - uidNumber: 10001
 - gidNumber: 5001
 - gecos: alice doe
 - homeDirectory: /home/alice
 - loginShell: /bin/bash

testing pam_authenticate

pam_authenticate for user [alice]: Success

PAM Environment:
 - no env -
```

```
vagrant@ldap-client:~$ sudo sssctl user-checks alice -a acct -s su-l
user: alice
action: acct
service: su-l

SSSD nss user lookup result:
 - user name: alice
 - user id: 10001
 - group id: 5001
 - gecos: alice doe
 - home directory: /home/alice
 - shell: /bin/bash

SSSD InfoPipe user lookup result:
 - name: alice
 - uidNumber: 10001
 - gidNumber: 5001
 - gecos: alice doe
 - homeDirectory: /home/alice
 - loginShell: /bin/bash

testing pam_acct_mgmt

pam_acct_mgmt: Success

PAM Environment:
 - no env -
```

```
vagrant@ldap-client:~$ sudo cp /etc/pam.d/common-auth /etc/pam.d/common-auth.backup
vagrant@ldap-client:~$ sudo sed -i 's/pam_sss.so use_first_pass/pam_sss.so try_first_pass/' /etc/pam.d/common-auth
vagrant@ldap-client:~$ grep pam_sss /etc/pam.d/common-auth
auth    [success=1 default=ignore]      pam_sss.so try_first_pass
```

```
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
```

```
vagrant@ldap-client:~$ sudo sed -i 's/pam_sss.so try_first_pass/pam_sss.so use_first_pass/' /etc/pam.d/common-auth
vagrant@ldap-client:~$ sudo nano /etc/sssd/sssd.conf
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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

ldap_id_use_start_tls = false

ldap_auth_disable_tls_never_use_in_production = true
```

```
vagrant@ldap-client:~$ sudo chmod 600 /etc/sssd/sssd.conf
sudo systemctl restart sssd
sudo sss_cache -E
```

```
vagrant@ldap-client:~$ su - alice
Password:
su: Authentication failure
```

```
vagrant@ldap-client:~$ sudo sed -i 's/pam_sss.so try_first_pass/pam_sss.so use_first_pass/' /etc/pam.d/common-auth
```

############################################################################################################

Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

Loading personal and system profiles took 663ms.

```
PS C:\Users\Admin> cd "C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_client"
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_client> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Clearing any previously set forwarded ports...
==> default: Fixed port collision for 22 => 2222. Now on port 2200.
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2200 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2200
    default: SSH username: vagrant
    default: SSH auth method: private key
    default: Warning: Connection reset. Retrying...
    default: Warning: Connection aborted. Retrying...
    default: Warning: Connection reset. Retrying...
    default: Warning: Connection aborted. Retrying...
==> default: Machine booted and ready!
==> default: Checking for guest additions in VM...
==> default: Setting hostname...
==> default: Configuring and enabling network interfaces...
==> default: Mounting shared folders...
    default: C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab/OpenLDAP_client => /vagrant
==> default: Machine already provisioned. Run `vagrant provision` or use the `--provision`
==> default: flag to force provisioning. Provisioners marked to run always will still run.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_client> vagrant ssh
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Dec 10 07:54:54 AM UTC 2026

  System load:           0.57
  Usage of /:            17.0% of 30.34GB
  Memory usage:          36%
  Swap usage:            0%
  Processes:             137
  Users logged in:       0
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
Last login: Wed Dec  9 15:06:21 2026 from 10.0.2.2
```

```
vagrant@ldap-client:~$ sudo systemctl status sssd
● sssd.service - System Security Services Daemon
     Loaded: loaded (/lib/systemd/system/sssd.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2026-12-10 08:17:44 UTC; 2min 30s ago
   Main PID: 655 (sssd)
      Tasks: 4 (limit: 709)
     Memory: 45.8M
        CPU: 1.165s
     CGroup: /system.slice/sssd.service
             ├─655 /usr/sbin/sssd -i --logger=files
             ├─721 /usr/libexec/sssd/sssd_be --domain LDAP --uid 0 --gid 0 --logger=files
             ├─750 /usr/libexec/sssd/sssd_nss --uid 0 --gid 0 --logger=files
             └─751 /usr/libexec/sssd/sssd_pam --uid 0 --gid 0 --logger=files

Dec 10 08:17:35 ldap-client systemd[1]: Starting System Security Services Daemon...
Dec 10 08:17:38 ldap-client sssd[655]: Starting up
Dec 10 08:17:39 ldap-client sssd_be[721]: Starting up
Dec 10 08:17:42 ldap-client sssd_pam[751]: Starting up
Dec 10 08:17:42 ldap-client sssd_nss[750]: Starting up
Dec 10 08:17:44 ldap-client systemd[1]: Started System Security Services Daemon.
```

```
vagrant@ldap-client:~$ ssh alice@localhost
The authenticity of host 'localhost (127.0.0.1)' can't be established.
ED25519 key fingerprint is SHA256:CifvuKnCFUxaTaHjJPvXJRQcfQVeROGRu5rhIY1FQYs.
This key is not known by any other names
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added 'localhost' (ED25519) to the list of known hosts.
alice@localhost's password:
Creating directory '/home/alice'.
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Dec 10 08:24:52 AM UTC 2026

  System load:           0.16
  Usage of /:            17.0% of 30.34GB
  Memory usage:          32%
  Swap usage:            0%
  Processes:             141
  Users logged in:       1
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.

The programs included with the Ubuntu system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.

Ubuntu comes with ABSOLUTELY NO WARRANTY, to the extent permitted by
applicable law.
```

```
alice@ldap-client:~$ whoami
alice
```

```
alice@ldap-client:~$ id
uid=10001(alice) gid=5001(IT_Admins) groups=5001(IT_Admins)
```

```
alice@ldap-client:~$ pwd
/home/alice
```

```
alice@ldap-client:~$ groups
IT_Admins
```

```
alice@ldap-client:~$ ls -ld /home/alice
drwxr-x--- 3 alice IT_Admins 4096 Dec 10 08:24 /home/alice
```

```
alice@ldap-client:~$ exit
logout
Connection to localhost closed.
```

```
vagrant@ldap-client:~$ sudo mkdir -p /srv/IT_Admins
```

```
vagrant@ldap-client:~$ sudo chown root:IT_Admins /srv/IT_Admins
```

```
vagrant@ldap-client:~$ sudo chmod 2770 /srv/IT_Admins
```

```
vagrant@ldap-client:~$ ls -ld /srv/IT_Admins
drwxrws--- 2 root IT_Admins 4096 Dec 10 08:27 /srv/IT_Admins
```

```
vagrant@ldap-client:~$ ssh alice@localhost
alice@localhost's password:
Permission denied, please try again.
alice@localhost's password:
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Dec 10 08:28:19 AM UTC 2026

  System load:           0.06
  Usage of /:            17.0% of 30.34GB
  Memory usage:          32%
  Swap usage:            0%
  Processes:             142
  Users logged in:       1
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
Last login: Thu Dec 10 08:24:55 2026 from 127.0.0.1
```

```
alice@ldap-client:~$ cd /srv/IT_Admins
alice@ldap-client:/srv/IT_Admins$ touch alice-test.txt
alice@ldap-client:/srv/IT_Admins$ ls -l
total 0
-rw-r--r-- 1 alice IT_Admins 0 Dec 10 08:28 alice-test.txt
```

```
alice@ldap-client:/srv/IT_Admins$ exit
logout
Connection to localhost closed.
```

```
vagrant@ldap-client:~$ ssh bob@localhost
bob@localhost's password:
Creating directory '/home/bob'.
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Dec 10 08:29:28 AM UTC 2026

  System load:           0.02
  Usage of /:            17.0% of 30.34GB
  Memory usage:          33%
  Swap usage:            0%
  Processes:             144
  Users logged in:       1
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.

The programs included with the Ubuntu system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.

Ubuntu comes with ABSOLUTELY NO WARRANTY, to the extent permitted by
applicable law.
```

```
bob@ldap-client:~$ cd /srv/IT_Admins
```

```
bob@ldap-client:/srv/IT_Admins$ id
uid=10002(bob) gid=5001(IT_Admins) groups=5001(IT_Admins)
```

```
bob@ldap-client:/srv/IT_Admins$ groups
IT_Admins
```

```
bob@ldap-client:/srv/IT_Admins$ exit
logout
Connection to localhost closed.
```

```
vagrant@ldap-client:~$ ssh carol@localhost
carol@localhost's password:


Creating directory '/home/carol'.
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Dec 10 08:29:28 AM UTC 2026

  System load:           0.02
  Usage of /:            17.0% of 30.34GB
  Memory usage:          33%
  Swap usage:            0%
  Processes:             144
  Users logged in:       1
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.

The programs included with the Ubuntu system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.

Ubuntu comes with ABSOLUTELY NO WARRANTY, to the extent permitted by
applicable law.
```

```
carol@ldap-client:~$ id
uid=10003(carol) gid=5002(Staff) groups=5002(Staff)
```

```
carol@ldap-client:~$ cd /srv/IT_Admins
-bash: cd: /srv/IT_Admins: Permission denied
```

```
carol@ldap-client:~$ exit
logout
Connection to localhost closed.
```

```
vagrant@ldap-client:~$ su - alice
Password:
```

```
alice@ldap-client:~$ id
uid=10001(alice) gid=5001(IT_Admins) groups=5001(IT_Admins)
```

```
alice@ldap-client:~$ whoami
alice
```

```
alice@ldap-client:~$ groups
IT_Admins
```

```
alice@ldap-client:~$ hostname -I
10.0.2.15 192.168.33.10 fd17:625c:f037:2:a00:27ff:fe16:ddef
```

```
alice@ldap-client:~$ sudo cp /tmp/ldap-lab-ca.crt /usr/local/share/ca-certificates/ldap-lab-ca.crt
sudo update-ca-certificates
[sudo] password for alice:
alice is not in the sudoers file.  This incident will be reported.
[sudo] password for alice:
Sorry, try again.
[sudo] password for alice:
alice is not in the sudoers file.  This incident will be reported.
```

```
alice@ldap-client:~$ exit
logout
```

```
vagrant@ldap-client:~$ sudo cp /tmp/ldap-lab-ca.crt /usr/local/share/ca-certificates/ldap-lab-ca.crt
vagrant@ldap-client:~$ sudo update-ca-certificates
Updating certificates in /etc/ssl/certs...
rehash: warning: skipping ca-certificates.crt,it does not contain exactly one certificate or CRL
1 added, 0 removed; done.
Running hooks in /etc/ca-certificates/update.d...
done.
```

```
vagrant@ldap-client:~$ sudo nano /etc/sssd/sssd.conf
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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

ldap_auth_disable_tls_never_use_in_production = true
```

```
vagrant@ldap-client:~$ sudo nano /etc/sssd/sssd.conf
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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

```
vagrant@ldap-client:~$ sudo cat /etc/sssd/sssd.conf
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

```
vagrant@ldap-client:~$ sudo systemctl restart sssd
vagrant@ldap-client:~$ sudo systemctl status sssd --no-pager
● sssd.service - System Security Services Daemon
     Loaded: loaded (/lib/systemd/system/sssd.service; enabled; vendor preset: enabled)
     Active: active (running) since Thu 2026-12-10 08:52:14 UTC; 5s ago
   Main PID: 2912 (sssd)
      Tasks: 4 (limit: 709)
     Memory: 36.4M
        CPU: 403ms
     CGroup: /system.slice/sssd.service
             ├─2912 /usr/sbin/sssd -i --logger=files
             ├─2913 /usr/libexec/sssd/sssd_be --domain LDAP --uid 0 --gid 0 --logger=files
             ├─2914 /usr/libexec/sssd/sssd_nss --uid 0 --gid 0 --logger=files
             └─2915 /usr/libexec/sssd/sssd_pam --uid 0 --gid 0 --logger=files

Dec 10 08:52:14 ldap-client systemd[1]: Starting System Security Services Daemon...
Dec 10 08:52:14 ldap-client sssd[2912]: Starting up
Dec 10 08:52:14 ldap-client sssd_be[2913]: Starting up
Dec 10 08:52:14 ldap-client sssd_pam[2915]: Starting up
Dec 10 08:52:14 ldap-client sssd_nss[2914]: Starting up
Dec 10 08:52:14 ldap-client systemd[1]: Started System Security Services Daemon.
```

```
vagrant@ldap-client:~$ getent passwd alice
alice:*:10001:5001:alice doe:/home/alice:/bin/bash
```

```
vagrant@ldap-client:~$ sudo sss_cache -E
vagrant@ldap-client:~$ sudo systemctl restart sssd
```

```
vagrant@ldap-client:~$ getent passwd alice
alice:*:10001:5001:alice doe:/home/alice:/bin/bash
```

```
vagrant@ldap-client:~$ ldapwhoami -x -ZZ \
  -H ldap://192.168.33.253 \
  -D "uid=alice,ou=people,dc=example,dc=com" -W
Enter LDAP Password:
dn:uid=alice,ou=people,dc=example,dc=com
```

```
vagrant@ldap-client:~$ su - alice
Password:
alice@ldap-client:~$ whoami
alice
```

```
alice@ldap-client:~$ id
uid=10001(alice) gid=5001(IT_Admins) groups=5001(IT_Admins)
```

```
alice@ldap-client:~$ exit
logout
```

```
vagrant@ldap-client:~$ exit
logout
```

PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_client>