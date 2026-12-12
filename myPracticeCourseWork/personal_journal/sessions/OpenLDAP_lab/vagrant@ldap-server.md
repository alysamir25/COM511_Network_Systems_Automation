Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

Loading personal and system profiles took 563ms.

````
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Box 'ubuntu-18.04-amd64' could not be found. Attempting to find and install...
    default: Box Provider: virtualbox
    default: Box Version: >= 0
==> default: Box file was not detected as metadata. Adding it directly...
==> default: Adding box 'ubuntu-18.04-amd64' (v0) for provider: virtualbox (amd64)
    default: Downloading: ubuntu-18.04-amd64
    default:
An error occurred while downloading the remote file. The error
message, if any, is reproduced below. Please fix this error and try
again.

Couldn't open file C:/Users/Admin/Desktop/ldap-vagrant-master/ldap-vagrant-master/ubuntu-18.04-amd64
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Box 'ubuntu-18.04-amd64' could not be found. Attempting to find and install...
    default: Box Provider: virtualbox
    default: Box Version: >= 0
==> default: Box file was not detected as metadata. Adding it directly...
==> default: Adding box 'ubuntu-18.04-amd64' (v0) for provider: virtualbox (amd64)
    default: Downloading: ubuntu-18.04-amd64
    default:
An error occurred while downloading the remote file. The error
message, if any, is reproduced below. Please fix this error and try
again.

Couldn't open file C:/Users/Admin/Desktop/ldap-vagrant-master/ldap-vagrant-master/ubuntu-18.04-amd64
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant halt
==> default: VM not created. Moving on...
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant status
Current machine states:

default                   not created (virtualbox)

The environment has not yet been created. Run `vagrant up` to
create the environment. If a machine is not created, only the
default provider will be shown. So if a provider is not listed,
then the machine is not created for that environment.
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Box 'ubuntu-18.04-amd64' could not be found. Attempting to find and install...
    default: Box Provider: virtualbox
    default: Box Version: >= 0
==> default: Box file was not detected as metadata. Adding it directly...
==> default: Adding box 'ubuntu-18.04-amd64' (v0) for provider: virtualbox (amd64)
    default: Downloading: ubuntu-18.04-amd64
    default:
An error occurred while downloading the remote file. The error
message, if any, is reproduced below. Please fix this error and try
again.

Couldn't open file C:/Users/Admin/Desktop/ldap-vagrant-master/ldap-vagrant-master/ubuntu-18.04-amd64
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant status
Current machine states:

default                   not created (virtualbox)

The environment has not yet been created. Run `vagrant up` to
create the environment. If a machine is not created, only the
default provider will be shown. So if a provider is not listed,
then the machine is not created for that environment.
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Box 'ubento/ubuntu-22.04' could not be found. Attempting to find and install...
    default: Box Provider: virtualbox
    default: Box Version: >= 0
The box 'ubento/ubuntu-22.04' could not be found or could not be accessed in the remote catalog.
If this is a private box on the HashiCorp Vagrant Public Registry, please verify
you're logged in via `vagrant cloud auth login`. Also, please double-check the name.
The expanded URL and error message are shown below:

URL: ["https://vagrantcloud.com/ubento/ubuntu-22.04"]
Error: The requested URL returned error: 404
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Preparing master VM for linked clones...
    default: This is a one time operation. Once the master VM is prepared,
    default: it will be used as a base for linked clones, making the creation
    default: of new VMs take milliseconds on a modern system.
==> default: Importing base box 'bento/ubuntu-22.04'...
==> default: Cloning VM...
==> default: Matching MAC address for NAT networking...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Setting the name of the VM: ldap-vagrant-master_default_1796815117225_95044
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
Timed out while waiting for the machine to boot. This means that
Vagrant was unable to communicate with the guest machine within
the configured ("config.vm.boot_timeout" value) time period.

If you look above, you should be able to see the error(s) that
Vagrant had when attempting to connect to the machine. These errors
are usually good hints as to what may be wrong.

If you're using a custom box, make sure that networking is properly
working and you're able to connect to the machine. It is a common
problem that networking isn't setup properly in these boxes.
Verify that authentication configurations are also setup properly,
as well.

If the box appears to be booting properly, you may want to increase
the timeout ("config.vm.boot_timeout") value.
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant ssh
vagrant@127.0.0.1's password:
vagrant@127.0.0.1's password:
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant halt
==> default: Attempting graceful shutdown of VM...
    default:
    default: Vagrant insecure key detected. Vagrant will automatically replace
    default: this with a newly generated keypair for better security.
    default:
    default: Inserting generated public key within guest...
    default: Removing insecure key from the guest if it's present...
    default: Key inserted! Disconnecting and reconnecting using new SSH key...
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant up --provision
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Clearing any previously set forwarded ports...
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
The guest machine entered an invalid state while waiting for it
to boot. Valid states are 'starting, running, paused'. The machine is in the
'poweroff' state. Please verify everything is configured
properly and try again.

If the provider you're using has a GUI that comes with it,
it is often helpful to open that and watch the machine, since the
GUI often has more helpful error messages than Vagrant can retrieve.
For example, if you're using VirtualBox, run `vagrant up` while the
VirtualBox GUI is open.

The primary issue for this error is that the provider you're using
is not properly configured. This is very rarely a Vagrant issue.
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant halt
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant destroy
    default: Are you sure you want to destroy the 'default' VM? [y/N] y
==> default: Destroying VM and associated drives...
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Cloning VM...
==> default: Matching MAC address for NAT networking...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Setting the name of the VM: ldap-vagrant-master_default_1796816082652_6808
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
    default: Warning: Connection reset. Retrying...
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
    default: C:/Users/Admin/Desktop/ldap-vagrant-master/ldap-vagrant-master => /vagrant
==> default: Running provisioner: shell...
    default: Running: C:/Users/Admin/AppData/Local/Temp/vagrant-shell20261209-49504-mma349.sh
    default: + config_organization_name=Example
    default: ++ hostname --fqdn
    default: + config_fqdn=ldap.example.com
    default: ++ hostname --domain
    default: + config_domain=example.com
    default: ++ sed 's/\./,dc=/g'
    default: ++ echo example.com
    default: + config_domain_dc=dc=example,dc=com
    default: + config_admin_dn=cn=admin,dc=example,dc=com
    default: + config_admin_password=password
    default: + echo '127.0.0.1 ldap.example.com'
    default: + apt-get install -y --no-install-recommends vim
    default: Reading package lists...
    default: Building dependency tree...
    default: Reading state information...
    default: vim is already the newest version (2:8.2.3995-1ubuntu2.24).
    default: 0 upgraded, 0 newly installed, 0 to remove and 2 not upgraded.
    default: + cat
    default: + debconf-set-selections
    default: + apt-get install -y --no-install-recommends slapd ldap-utils
    default: Reading package lists...
    default: Building dependency tree...
    default: Reading state information...
    default: The following additional packages will be installed:
    default:   libltdl7 libodbc2
    default: Suggested packages:
    default:   libsasl2-modules-gssapi-mit | libsasl2-modules-gssapi-heimdal
    default:   odbc-postgresql tdsodbc
    default: The following NEW packages will be installed:
    default:   ldap-utils libltdl7 libodbc2 slapd
    default: 0 upgraded, 4 newly installed, 0 to remove and 2 not upgraded.
    default: Need to get 1,883 kB of archives.
    default: After this operation, 6,476 kB of additional disk space will be used.
    default: Get:1 http://us.archive.ubuntu.com/ubuntu jammy/main amd64 libltdl7 amd64 2.4.6-15build2 [39.6 kB]
    default: Get:2 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 libodbc2 amd64 2.3.9-5ubuntu0.1 [159 kB]
    default: Err:3 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 slapd amd64 2.5.19+dfsg-0ubuntu0.22.04.1
    default:   404  Not Found [IP: 91.189.91.82 80]
    default: Err:4 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 ldap-utils amd64 2.5.19+dfsg-0ubuntu0.22.04.1
    default:   404  Not Found [IP: 91.189.91.82 80]
    default: Fetched 199 kB in 6s (32.2 kB/s)
    default: E: Failed to fetch http://us.archive.ubuntu.com/ubuntu/pool/main/o/openldap/slapd_2.5.19%2bdfsg-0ubuntu0.22.04.1_amd64.deb  404  Not Found [IP: 91.189.91.82 80]
    default: E: Failed to fetch http://us.archive.ubuntu.com/ubuntu/pool/main/o/openldap/ldap-utils_2.5.19%2bdfsg-0ubuntu0.22.04.1_amd64.deb  404  Not Found [IP: 91.189.91.82 80]
    default: E: Unable to fetch some archives, maybe run apt-get update or try with --fix-missing?
The SSH command responded with a non-zero exit status. Vagrant
assumes that this means the command failed. The output for this command
should be in the log above. Please read the output to determine what
went wrong.
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant ssh
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Wed Dec  9 11:39:48 AM UTC 2026

  System load:           0.39
  Usage of /:            15.7% of 30.34GB
  Memory usage:          23%
  Swap usage:            0%
  Processes:             157
  Users logged in:       0
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
vagrant@ldap:~$ sudo apt-get install -y --no-install-recommends slapd ldap-utils
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following additional packages will be installed:
  libltdl7 libodbc2
Suggested packages:
  libsasl2-modules-gssapi-mit | libsasl2-modules-gssapi-heimdal odbc-postgresql tdsodbc
The following NEW packages will be installed:
  ldap-utils libltdl7 libodbc2 slapd
0 upgraded, 4 newly installed, 0 to remove and 2 not upgraded.
Need to get 1,684 kB/1,883 kB of archives.
After this operation, 6,476 kB of additional disk space will be used.
Err:1 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 slapd amd64 2.5.19+dfsg-0ubuntu0.22.04.1
  404  Not Found [IP: 91.189.91.83 80]
Err:2 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 ldap-utils amd64 2.5.19+dfsg-0ubuntu0.22.04.1
  404  Not Found [IP: 91.189.91.83 80]
E: Failed to fetch http://us.archive.ubuntu.com/ubuntu/pool/main/o/openldap/slapd_2.5.19%2bdfsg-0ubuntu0.22.04.1_amd64.deb  404  Not Found [IP: 91.189.91.83 80]
E: Failed to fetch http://us.archive.ubuntu.com/ubuntu/pool/main/o/openldap/ldap-utils_2.5.19%2bdfsg-0ubuntu0.22.04.1_amd64.deb  404  Not Found [IP: 91.189.91.83 80]
E: Unable to fetch some archives, maybe run apt-get update or try with --fix-missing?
```

```
vagrant@ldap:~$ sudo apt-get update
Get:1 http://security.ubuntu.com/ubuntu jammy-security InRelease [129 kB]
Hit:2 http://us.archive.ubuntu.com/ubuntu jammy InRelease
Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates InRelease [128 kB]
Get:4 http://us.archive.ubuntu.com/ubuntu jammy-backports InRelease [127 kB]
Get:5 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages [3,830 kB]
Get:6 http://security.ubuntu.com/ubuntu jammy-security/main Translation-en [532 kB]
Get:7 http://security.ubuntu.com/ubuntu jammy-security/restricted amd64 Packages [6,800 kB]
Get:8 http://security.ubuntu.com/ubuntu jammy-security/restricted Translation-en [1,303 kB]
Get:9 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages [1,097 kB]
Get:10 http://security.ubuntu.com/ubuntu jammy-security/universe Translation-en [254 kB]
Get:11 http://security.ubuntu.com/ubuntu jammy-security/multiverse amd64 Packages [88.5 kB]
Get:12 http://security.ubuntu.com/ubuntu jammy-security/multiverse Translation-en [13.9 kB]
Get:13 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages [4,086 kB]
Get:14 http://us.archive.ubuntu.com/ubuntu jammy-updates/main Translation-en [597 kB]
Get:15 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted amd64 Packages [7,045 kB]
Get:16 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted Translation-en [1,349 kB]
Get:17 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe amd64 Packages [1,328 kB]
Get:18 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe Translation-en [341 kB]
Get:19 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse amd64 Packages [86.3 kB]
Get:20 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse Translation-en [16.4 kB]
Get:21 http://us.archive.ubuntu.com/ubuntu jammy-backports/main amd64 Packages [70.2 kB]
Get:22 http://us.archive.ubuntu.com/ubuntu jammy-backports/main Translation-en [11.4 kB]
Get:23 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe amd64 Packages [30.8 kB]
Get:24 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe Translation-en [16.9 kB]
Fetched 29.3 MB in 47s (626 kB/s)
Reading package lists... Done
```

```
vagrant@ldap:~$ sudo apt-get install -y --no-install-recommends slapd ldap-utils
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
The following additional packages will be installed:
  libldap-2.5-0 libltdl7 libodbc2
Suggested packages:
  libsasl2-modules-gssapi-mit | libsasl2-modules-gssapi-heimdal odbc-postgresql tdsodbc
The following NEW packages will be installed:
  ldap-utils libltdl7 libodbc2 slapd
The following packages will be upgraded:
  libldap-2.5-0
1 upgraded, 4 newly installed, 0 to remove and 219 not upgraded.
Need to get 1,869 kB/2,067 kB of archives.
After this operation, 6,476 kB of additional disk space will be used.
Get:1 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 libldap-2.5-0 amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [184 kB]
Get:2 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 slapd amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [1,538 kB]
Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 ldap-utils amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [147 kB]
Fetched 1,869 kB in 4s (476 kB/s)
Preconfiguring packages ...
(Reading database ... 45823 files and directories currently installed.)
Preparing to unpack .../libldap-2.5-0_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
Unpacking libldap-2.5-0:amd64 (2.5.20+dfsg-0ubuntu0.22.04.1) over (2.5.19+dfsg-0ubuntu0.22.04.1) ...
Selecting previously unselected package libltdl7:amd64.
Preparing to unpack .../libltdl7_2.4.6-15build2_amd64.deb ...
Unpacking libltdl7:amd64 (2.4.6-15build2) ...
Selecting previously unselected package libodbc2:amd64.
Preparing to unpack .../libodbc2_2.3.9-5ubuntu0.1_amd64.deb ...
Unpacking libodbc2:amd64 (2.3.9-5ubuntu0.1) ...
Selecting previously unselected package slapd.
Preparing to unpack .../slapd_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
Unpacking slapd (2.5.20+dfsg-0ubuntu0.22.04.1) ...
Selecting previously unselected package ldap-utils.
Preparing to unpack .../ldap-utils_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
Unpacking ldap-utils (2.5.20+dfsg-0ubuntu0.22.04.1) ...
Setting up libldap-2.5-0:amd64 (2.5.20+dfsg-0ubuntu0.22.04.1) ...
Setting up libltdl7:amd64 (2.4.6-15build2) ...
Setting up libodbc2:amd64 (2.3.9-5ubuntu0.1) ...
Setting up slapd (2.5.20+dfsg-0ubuntu0.22.04.1) ...
  Creating new user openldap... done.
  Creating initial configuration... done.
  Creating LDAP directory... done.
Setting up ldap-utils (2.5.20+dfsg-0ubuntu0.22.04.1) ...
Processing triggers for libc-bin (2.35-0ubuntu3.11) ...
Processing triggers for ufw (0.36.1-4ubuntu0.1) ...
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
vagrant@ldap:~$ ifconfig
-bash: ifconfig: command not found
```

```
vagrant@ldap:~$ ip addr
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
       valid_lft 85416sec preferred_lft 85416sec
    inet6 fd17:625c:f037:2:a00:27ff:fe16:ddef/64 scope global dynamic mngtmpaddr noprefixroute
       valid_lft 86240sec preferred_lft 14240sec
    inet6 fe80::a00:27ff:fe16:ddef/64 scope link
       valid_lft forever preferred_lft forever
3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 08:00:27:1c:52:0a brd ff:ff:ff:ff:ff:ff
    altname enp0s8
    inet 192.168.33.253/24 brd 192.168.33.255 scope global eth1
       valid_lft forever preferred_lft forever
    inet6 fe80::a00:27ff:fe1c:520a/64 scope link
       valid_lft forever preferred_lft forever
```

```
vagrant@ldap:~$ sudo su
root@ldap:/home/vagrant# exit
exit
```

```
vagrant@ldap:~$ sudo systemctl status sldap
Unit sldap.service could not be found.
```

```
vagrant@ldap:~$ sudo systemctl status slapd
● slapd.service - LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)
     Loaded: loaded (/etc/init.d/slapd; generated)
    Drop-In: /usr/lib/systemd/system/slapd.service.d
             └─slapd-remain-after-exit.conf
     Active: active (running) since Wed 2026-12-09 11:41:59 UTC; 14min ago
       Docs: man:systemd-sysv-generator(8)
    Process: 2313 ExecStart=/etc/init.d/slapd start (code=exited, status=0/SUCCESS)
      Tasks: 3 (limit: 1011)
     Memory: 3.5M
        CPU: 212ms
     CGroup: /system.slice/slapd.service
             └─2320 /usr/sbin/slapd -h "ldap:/// ldapi:///" -g openldap -u openldap -F /etc/ldap/slapd.d

Dec 09 11:41:58 ldap systemd[1]: Starting LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)...
Dec 09 11:41:59 ldap slapd[2313]:  * Starting OpenLDAP slapd
Dec 09 11:41:59 ldap slapd[2319]: @(#) $OpenLDAP: slapd 2.5.20+dfsg-0ubuntu0.22.04.1 (Sep 24 2025 13:40:37) $
                                          Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Dec 09 11:41:59 ldap slapd[2320]: slapd starting
Dec 09 11:41:59 ldap slapd[2313]:    ...done.
Dec 09 11:41:59 ldap systemd[1]: Started LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol).
```

```
vagrant@ldap:~$ exit
logout
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master> vagrant halt
==> default: Attempting graceful shutdown of VM...
```

```
PS C:\Users\Admin\Desktop\ldap-vagrant-master\ldap-vagrant-master>
```

###################################################################################################

Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> Get-ChildItem


    Directory: C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        09/12/2026     14:18                .vagrant
d-----        09/12/2026     14:18                avatars
d-----        09/12/2026     14:18                examples
-a----        09/12/2026     11:13            105 .gitignore
-a----        09/12/2026     14:25           2416 provision.sh
-a----        09/12/2026     11:13           1534 README.md
-a----        09/12/2026     11:33            615 Vagrantfile
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> Get-ChildItem .\avatars


    Directory: C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\avatars


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----        09/12/2026     11:13           1976 avatar-0.jpg
-a----        09/12/2026     11:13           2099 avatar-1.jpg
-a----        09/12/2026     11:13           2047 avatar-2.jpg
-a----        09/12/2026     11:13           2237 avatar-3.jpg
-a----        09/12/2026     11:13           2306 avatar-4.jpg
-a----        09/12/2026     11:13           2042 avatar-5.jpg
-a----        09/12/2026     11:13           2068 avatar-6.jpg
-a----        09/12/2026     11:13           2268 avatar-7.jpg
-a----        09/12/2026     11:13        1452959 avatars.svg
-a----        09/12/2026     11:13            322 Makefile
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> Get-ChildItem .\avatars\avatar-*.jpg | Measure-Object


Count    : 8
Average  :
Sum      :
Maximum  :
Minimum  :
Property :
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Cloning VM...
==> default: Matching MAC address for NAT networking...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Setting the name of the VM: OpenLDAP_lab_default_1796827464368_55488
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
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
    default: C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab => /vagrant
==> default: Running provisioner: shell...
    default: Running: C:/Users/Admin/AppData/Local/Temp/vagrant-shell20261209-53200-1j5lwn.sh
    default: + config_organization_name=Example
    default: ++ hostname --fqdn
    default: + config_fqdn=ldap.example.com
    default: ++ hostname --domain
    default: + config_domain=example.com
    default: ++ echo example.com
    default: ++ sed 's/\./,dc=/g'
    default: + config_domain_dc=dc=example,dc=com
    default: + config_admin_dn=cn=admin,dc=example,dc=com
    default: + config_admin_password=vagrant
    default: + echo '127.0.0.1 ldap.example.com'
    default: + apt-get update
    default: Get:1 http://security.ubuntu.com/ubuntu jammy-security InRelease [129 kB]
    default: Hit:2 http://us.archive.ubuntu.com/ubuntu jammy InRelease
    default: Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates InRelease [128 kB]
    default: Get:4 http://us.archive.ubuntu.com/ubuntu jammy-backports InRelease [127 kB]
    default: Get:5 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages[4,086 kB]
    default: Get:6 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages [3,830 kB]
    default: Get:7 http://us.archive.ubuntu.com/ubuntu jammy-updates/main Translation-en[597 kB]
    default: Get:8 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted amd64 Packages [7,045 kB]
    default: Get:9 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted Translation-en [1,349 kB]
    default: Get:10 http://security.ubuntu.com/ubuntu jammy-security/main Translation-en[532 kB]
    default: Get:11 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe amd64 Packages [1,328 kB]
    default: Get:12 http://security.ubuntu.com/ubuntu jammy-security/restricted amd64 Packages [6,800 kB]
    default: Get:13 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe Translation-en [341 kB]
    default: Get:14 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse amd64 Packages [86.3 kB]
    default: Get:15 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse Translation-en [16.4 kB]
    default: Get:16 http://us.archive.ubuntu.com/ubuntu jammy-backports/main amd64 Packages [70.2 kB]
    default: Get:17 http://us.archive.ubuntu.com/ubuntu jammy-backports/main Translation-en [11.4 kB]
    default: Get:18 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe amd64 Packages [30.8 kB]
    default: Get:19 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe Translation-en [16.9 kB]
    default: Get:20 http://security.ubuntu.com/ubuntu jammy-security/restricted Translation-en [1,303 kB]
    default: Get:21 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages [1,097 kB]
    default: Get:22 http://security.ubuntu.com/ubuntu jammy-security/universe Translation-en [254 kB]
    default: Get:23 http://security.ubuntu.com/ubuntu jammy-security/multiverse amd64 Packages [88.5 kB]
    default: Get:24 http://security.ubuntu.com/ubuntu jammy-security/multiverse Translation-en [13.9 kB]
    default: Fetched 29.3 MB in 39s (757 kB/s)
    default: Reading package lists...
    default: + apt-get install -y --no-install-recommends vim
    default: Reading package lists...
    default: Building dependency tree...
    default: Reading state information...
    default: The following additional packages will be installed:
    default:   vim-common vim-runtime vim-tiny
    default: Suggested packages:
    default:   ctags vim-doc vim-scripts indent
    default: The following packages will be upgraded:
    default:   vim vim-common vim-runtime vim-tiny
    default: 4 upgraded, 0 newly installed, 0 to remove and 216 not upgraded.
    default: Need to get 9,345 kB of archives.
    default: After this operation, 20.5 kB of additional disk space will be used.
    default: Get:1 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 vim amd64 2:8.2.3995-1ubuntu2.36 [1,733 kB]
    default: Get:2 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 vim-tinyamd64 2:8.2.3995-1ubuntu2.36 [707 kB]
    default: Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 vim-runtime all 2:8.2.3995-1ubuntu2.36 [6,824 kB]
    default: Get:4 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 vim-common all 2:8.2.3995-1ubuntu2.36 [81.5 kB]
    default: dpkg-preconfigure: unable to re-open stdin: No such file or directory
    default: Fetched 9,345 kB in 18s (520 kB/s)
(Reading database ... 45823 files and directories currently installed.)
    default: Preparing to unpack .../vim_2%3a8.2.3995-1ubuntu2.36_amd64.deb ...
    default: Unpacking vim (2:8.2.3995-1ubuntu2.36) over (2:8.2.3995-1ubuntu2.24) ...
    default: Preparing to unpack .../vim-tiny_2%3a8.2.3995-1ubuntu2.36_amd64.deb ...
    default: Unpacking vim-tiny (2:8.2.3995-1ubuntu2.36) over (2:8.2.3995-1ubuntu2.24) ...
    default: Preparing to unpack .../vim-runtime_2%3a8.2.3995-1ubuntu2.36_all.deb ...
    default: Unpacking vim-runtime (2:8.2.3995-1ubuntu2.36) over (2:8.2.3995-1ubuntu2.24) ...
    default: Preparing to unpack .../vim-common_2%3a8.2.3995-1ubuntu2.36_all.deb ...
    default: Unpacking vim-common (2:8.2.3995-1ubuntu2.36) over (2:8.2.3995-1ubuntu2.24)...
    default: Setting up vim-common (2:8.2.3995-1ubuntu2.36) ...
    default: Setting up vim-runtime (2:8.2.3995-1ubuntu2.36) ...
    default: Setting up vim (2:8.2.3995-1ubuntu2.36) ...
    default: Setting up vim-tiny (2:8.2.3995-1ubuntu2.36) ...
    default: Processing triggers for man-db (2.10.2-1) ...
    default:
    default: Running kernel seems to be up-to-date.
    default:
    default: No services need to be restarted.
    default:
    default: No containers need to be restarted.
    default:
    default: No user sessions are running outdated binaries.
    default:
    default: No VM guests are running outdated hypervisor (qemu) binaries on this host.
    default: + cat
    default: + debconf-set-selections
    default: + apt-get install -y --no-install-recommends slapd ldap-utils
    default: Reading package lists...
    default: Building dependency tree...
    default: Reading state information...
    default: The following additional packages will be installed:
    default:   libldap-2.5-0 libltdl7 libodbc2
    default: Suggested packages:
    default:   libsasl2-modules-gssapi-mit | libsasl2-modules-gssapi-heimdal
    default:   odbc-postgresql tdsodbc
    default: The following NEW packages will be installed:
    default:   ldap-utils libltdl7 libodbc2 slapd
    default: The following packages will be upgraded:
    default:   libldap-2.5-0
    default: 1 upgraded, 4 newly installed, 0 to remove and 215 not upgraded.
    default: Need to get 2,067 kB of archives.
    default: After this operation, 6,476 kB of additional disk space will be used.
    default: Get:1 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 libldap-2.5-0 amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [184 kB]
    default: Get:2 http://us.archive.ubuntu.com/ubuntu jammy/main amd64 libltdl7 amd64 2.4.6-15build2 [39.6 kB]
    default: Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 libodbc2amd64 2.3.9-5ubuntu0.1 [159 kB]
    default: Get:4 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 slapd amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [1,538 kB]
    default: Get:5 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 ldap-utils amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [147 kB]
    default: dpkg-preconfigure: unable to re-open stdin: No such file or directory
    default: Fetched 2,067 kB in 3s (780 kB/s)
(Reading database ... 45823 files and directories currently installed.)
    default: Preparing to unpack .../libldap-2.5-0_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
    default: Unpacking libldap-2.5-0:amd64 (2.5.20+dfsg-0ubuntu0.22.04.1) over (2.5.19+dfsg-0ubuntu0.22.04.1) ...
    default: Selecting previously unselected package libltdl7:amd64.
    default: Preparing to unpack .../libltdl7_2.4.6-15build2_amd64.deb ...
    default: Unpacking libltdl7:amd64 (2.4.6-15build2) ...
    default: Selecting previously unselected package libodbc2:amd64.
    default: Preparing to unpack .../libodbc2_2.3.9-5ubuntu0.1_amd64.deb ...
    default: Unpacking libodbc2:amd64 (2.3.9-5ubuntu0.1) ...
    default: Selecting previously unselected package slapd.
    default: Preparing to unpack .../slapd_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
    default: Unpacking slapd (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default: Selecting previously unselected package ldap-utils.
    default: Preparing to unpack .../ldap-utils_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
    default: Unpacking ldap-utils (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default: Setting up libldap-2.5-0:amd64 (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default: Setting up libltdl7:amd64 (2.4.6-15build2) ...
    default: Setting up libodbc2:amd64 (2.3.9-5ubuntu0.1) ...
    default: Setting up slapd (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default:   Creating new user openldap... done.
    default:   Creating initial configuration... done.
    default:   Creating LDAP directory... done.
    default: Setting up ldap-utils (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default: Processing triggers for libc-bin (2.35-0ubuntu3.11) ...
    default: Processing triggers for ufw (0.36.1-4ubuntu0.1) ...
    default: Processing triggers for man-db (2.10.2-1) ...
    default:
    default: Running kernel seems to be up-to-date.
    default:
    default: Services to be restarted:
    default:  systemctl restart packagekit.service
    default:
    default: No containers need to be restarted.
    default:
    default: No user sessions are running outdated binaries.
    default:
    default: No VM guests are running outdated hypervisor (qemu) binaries on this host.
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: adding new entry "ou=people,dc=example,dc=com"
    default:
    default: + people=(alice bob carol dave eve frank grace henry)
    default: + for n in "${!people[@]}"
    default: + add_person 0 alice
    default: + local n=0
    default: + shift
    default: + local name=alice
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-0.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=alice,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 1 bob
    default: + local n=1
    default: + shift
    default: + local name=bob
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ sed 's,^, ,g'
    default: ++ base64 -w 66 /vagrant/avatars/avatar-1.jpg
    default: adding new entry "uid=bob,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 2 carol
    default: + local n=2
    default: + shift
    default: + local name=carol
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-2.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=carol,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 3 dave
    default: + local n=3
    default: + shift
    default: + local name=dave
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-3.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=dave,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 4 eve
    default: + local n=4
    default: + shift
    default: + local name=eve
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-4.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=eve,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 5 frank
    default: + local n=5
    default: + shift
    default: + local name=frank
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-5.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=frank,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 6 grace
    default: + local n=6
    default: + shift
    default: + local name=grace
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-6.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=grace,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 7 henry
    default: + local n=7
    default: + shift
    default: + local name=henry
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-7.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=henry,ou=people,dc=example,dc=com"
    default:
    default: + grep -v '^$'
    default: + ldapsearch -Q -LLL -Y EXTERNAL -H ldapi:/// -b cn=config dn
    default: dn: cn=config
    default: dn: cn=module{0},cn=config
    default: dn: cn=schema,cn=config
    default: dn: cn={0}core,cn=schema,cn=config
    default: dn: cn={1}cosine,cn=schema,cn=config
    default: dn: cn={2}nis,cn=schema,cn=config
    default: dn: cn={3}inetorgperson,cn=schema,cn=config
    default: dn: olcDatabase={-1}frontend,cn=config
    default: dn: olcDatabase={0}config,cn=config
    default: dn: olcDatabase={1}mdb,cn=config
    default: + grep -v '^$'
    default: + ldapsearch -x -LLL -b dc=example,dc=com dn
    default: dn: dc=example,dc=com
    default: dn: ou=people,dc=example,dc=com
    default: dn: uid=alice,ou=people,dc=example,dc=com
    default: dn: uid=bob,ou=people,dc=example,dc=com
    default: dn: uid=carol,ou=people,dc=example,dc=com
    default: dn: uid=dave,ou=people,dc=example,dc=com
    default: dn: uid=eve,ou=people,dc=example,dc=com
    default: dn: uid=frank,ou=people,dc=example,dc=com
    default: dn: uid=grace,ou=people,dc=example,dc=com
    default: dn: uid=henry,ou=people,dc=example,dc=com
    default: + ldapsearch -x -LLL -b dc=example,dc=com '(objectClass=person)' cn mail
    default: dn: uid=alice,ou=people,dc=example,dc=com
    default: mail: alice@example.com
    default: cn: alice doe
    default:
    default: dn: uid=bob,ou=people,dc=example,dc=com
    default: mail: bob@example.com
    default: cn: bob doe
    default:
    default: dn: uid=carol,ou=people,dc=example,dc=com
    default: mail: carol@example.com
    default: cn: carol doe
    default:
    default: dn: uid=dave,ou=people,dc=example,dc=com
    default: mail: dave@example.com
    default: cn: dave doe
    default:
    default: dn: uid=eve,ou=people,dc=example,dc=com
    default: mail: eve@example.com
    default: cn: eve doe
    default:
    default: dn: uid=frank,ou=people,dc=example,dc=com
    default: mail: frank@example.com
    default: cn: frank doe
    default:
    default: dn: uid=grace,ou=people,dc=example,dc=com
    default: mail: grace@example.com
    default: cn: grace doe
    default:
    default: dn: uid=henry,ou=people,dc=example,dc=com
    default: mail: henry@example.com
    default: cn: henry doe
    default:
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> vagrant ssh
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Wed Dec  9 02:49:35 PM UTC 2026

  System load:           0.72
  Usage of /:            16.0% of 30.34GB
  Memory usage:          26%
  Swap usage:            0%
  Processes:             161
  Users logged in:       0
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
```

```
vagrant@ldap:~$ sudo systemctl status slapd
● slapd.service - LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)
     Loaded: loaded (/etc/init.d/slapd; generated)
    Drop-In: /usr/lib/systemd/system/slapd.service.d
             └─slapd-remain-after-exit.conf
     Active: active (running) since Wed 2026-12-09 14:48:38 UTC; 1min 43s ago
       Docs: man:systemd-sysv-generator(8)
    Process: 2434 ExecStart=/etc/init.d/slapd start (code=exited, status=0/SUCCESS)
      Tasks: 4 (limit: 1011)
     Memory: 3.9M
        CPU: 292ms
     CGroup: /system.slice/slapd.service
             └─2441 /usr/sbin/slapd -h "ldap:/// ldapi:///" -g openldap -u openldap -F /etc/ldap/slapd.d

Dec 09 14:48:38 ldap systemd[1]: Starting LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)...
Dec 09 14:48:38 ldap slapd[2434]:  * Starting OpenLDAP slapd
Dec 09 14:48:38 ldap slapd[2440]: @(#) $OpenLDAP: slapd 2.5.20+dfsg-0ubuntu0.22.04.1 (Sep 24 2025 13:40:37) $
                                          Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Dec 09 14:48:38 ldap slapd[2441]: slapd starting
Dec 09 14:48:38 ldap slapd[2434]:    ...done.
Dec 09 14:48:38 ldap systemd[1]: Started LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol).
```

```
vagrant@ldap:~$ ldapsearch -x -LLL -b dc=example,dc=com dn
dn: dc=example,dc=com

dn: ou=people,dc=example,dc=com

dn: uid=alice,ou=people,dc=example,dc=com

dn: uid=bob,ou=people,dc=example,dc=com

dn: uid=carol,ou=people,dc=example,dc=com

dn: uid=dave,ou=people,dc=example,dc=com

dn: uid=eve,ou=people,dc=example,dc=com

dn: uid=frank,ou=people,dc=example,dc=com

dn: uid=grace,ou=people,dc=example,dc=com

dn: uid=henry,ou=people,dc=example,dc=com
```

```
vagrant@ldap:~$ ldapadd -x -D "cn=admin,dc=example,dc=com" -W <<'EOF'
dn: ou=groups,dc=example,dc=com
objectClass: organizationalUnit
ou: groups

dn: cn=IT_Admins,ou=groups,dc=example,dc=com
objectClass: groupOfNames
cn: IT_Admins
member: uid=alice,ou=people,dc=example,dc=com
member: uid=bob,ou=people,dc=example,dc=com

dn: cn=Staff,ou=groups,dc=example,dc=com
objectClass: groupOfNames
cn: Staff
member: uid=carol,ou=people,dc=example,dc=com
member: uid=dave,ou=people,dc=example,dc=com
member: uid=eve,ou=people,dc=example,dc=com
member: uid=frank,ou=people,dc=example,dc=com

dn: cn=Managers,ou=groups,dc=example,dc=com
objectClass: groupOfNames
cn: Managers
member: uid=grace,ou=people,dc=example,dc=com
member: uid=henry,ou=people,dc=example,dc=com
EOF
Enter LDAP Password:
adding new entry "ou=groups,dc=example,dc=com"

adding new entry "cn=IT_Admins,ou=groups,dc=example,dc=com"

adding new entry "cn=Staff,ou=groups,dc=example,dc=com"

adding new entry "cn=Managers,ou=groups,dc=example,dc=com"
```

```
vagrant@ldap:~$ ldapsearch -x -LLL -b "ou=groups,dc=example,dc=com" "(objectClass=groupOfNames)" cn member
dn: cn=IT_Admins,ou=groups,dc=example,dc=com
cn: IT_Admins
member: uid=alice,ou=people,dc=example,dc=com
member: uid=bob,ou=people,dc=example,dc=com

dn: cn=Staff,ou=groups,dc=example,dc=com
cn: Staff
member: uid=carol,ou=people,dc=example,dc=com
member: uid=dave,ou=people,dc=example,dc=com
member: uid=eve,ou=people,dc=example,dc=com
member: uid=frank,ou=people,dc=example,dc=com

dn: cn=Managers,ou=groups,dc=example,dc=com
cn: Managers
member: uid=grace,ou=people,dc=example,dc=com
member: uid=henry,ou=people,dc=example,dc=com
```

```
vagrant@ldap:~$ sudo nano /tmp/posix-users.ldif
vagrant@ldap:~$ ldapmodify -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/posix-users.ldif
Enter LDAP Password:
modifying entry "uid=alice,ou=people,dc=example,dc=com"

modifying entry "uid=bob,ou=people,dc=example,dc=com"

modifying entry "uid=carol,ou=people,dc=example,dc=com"

modifying entry "uid=dave,ou=people,dc=example,dc=com"

modifying entry "uid=eve,ou=people,dc=example,dc=com"

modifying entry "uid=frank,ou=people,dc=example,dc=com"

modifying entry "uid=grace,ou=people,dc=example,dc=com"

modifying entry "uid=henry,ou=people,dc=example,dc=com"
```

```
vagrant@ldap:~$ sudo nano /tmp/posix-groups.ldif
vagrant@ldap:~$ ldapadd -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/posix-groups.ldif
Enter LDAP Password:
adding new entry "ou=linuxgroups,dc=example,dc=com"

adding new entry "cn=IT_Admins,ou=linuxgroups,dc=example,dc=com"

adding new entry "cn=Staff,ou=linuxgroups,dc=example,dc=com"

adding new entry "cn=Managers,ou=linuxgroups,dc=example,dc=com"
```

```
vagrant@ldap:~$ cat /tmp/posix-users.ldif
dn: uid=alice,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10001
-
add: gidNumber
gidNumber: 5001
-
add: homeDirectory
homeDirectory: /home/alice
-
add: loginShell
loginShell: /bin/bash

dn: uid=bob,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10002
-
add: gidNumber
gidNumber: 5001
-
add: homeDirectory
homeDirectory: /home/bob
-
add: loginShell
loginShell: /bin/bash

dn: uid=carol,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10003
-
add: gidNumber
gidNumber: 5002
-
add: homeDirectory
homeDirectory: /home/carol
-
add: loginShell
loginShell: /bin/bash

dn: uid=dave,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10004
-
add: gidNumber
gidNumber: 5002
-
add: homeDirectory
homeDirectory: /home/dave
-
add: loginShell
loginShell: /bin/bash

dn: uid=eve,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10005
-
add: gidNumber
gidNumber: 5002
-
add: homeDirectory
homeDirectory: /home/eve
-
add: loginShell
loginShell: /bin/bash

dn: uid=frank,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10006
-
add: gidNumber
gidNumber: 5002
-
add: homeDirectory
homeDirectory: /home/frank
-
add: loginShell
loginShell: /bin/bash

dn: uid=grace,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10007
-
add: gidNumber
gidNumber: 5003
-
add: homeDirectory
homeDirectory: /home/grace
-
add: loginShell
loginShell: /bin/bash

dn: uid=henry,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10008
-
add: gidNumber
gidNumber: 5003
-
add: homeDirectory
homeDirectory: /home/henry
-
add: loginShell
loginShell: /bin/bash
```

```
vagrant@ldap:~$ cat /tmp/posix-groups.ldif
dn: ou=linuxgroups,dc=example,dc=com
objectClass: organizationalUnit
ou: linuxgroups

dn: cn=IT_Admins,ou=linuxgroups,dc=example,dc=com
objectClass: posixGroup
cn: IT_Admins
gidNumber: 5001
memberUid: alice
memberUid: bob

dn: cn=Staff,ou=linuxgroups,dc=example,dc=com
objectClass: posixGroup
cn: Staff
gidNumber: 5002
memberUid: carol
memberUid: dave
memberUid: eve
memberUid: frank

dn: cn=Managers,ou=linuxgroups,dc=example,dc=com
objectClass: posixGroup
cn: Managers
gidNumber: 5003
memberUid: grace
memberUid: henry
```

```
vagrant@ldap:~$ nano /tmp/add-posixaccount.ldif
vagrant@ldap:~$ cat /tmp/add-posixaccount.ldif
dn: uid=alice,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=bob,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=carol,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=dave,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=eve,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=frank,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=grace,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=henry,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount
```

```
vagrant@ldap:~$ ldapmodify -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/add-posixaccount.ldif
Enter LDAP Password:
modifying entry "uid=alice,ou=people,dc=example,dc=com"

modifying entry "uid=bob,ou=people,dc=example,dc=com"

modifying entry "uid=carol,ou=people,dc=example,dc=com"

modifying entry "uid=dave,ou=people,dc=example,dc=com"

modifying entry "uid=eve,ou=people,dc=example,dc=com"

modifying entry "uid=frank,ou=people,dc=example,dc=com"

modifying entry "uid=grace,ou=people,dc=example,dc=com"

modifying entry "uid=henry,ou=people,dc=example,dc=com"
```

```
vagrant@ldap:~$ sudo slappasswd
New password:
Re-enter new password:
```

```
vagrant@ldap:~$ sudo slappasswd
New password:
Re-enter new password:
Password verification failed.
```

```
vagrant@ldap:~$ sudo slappasswd
New password:
Re-enter new password:
{SSHA}yi+TEhuDGbv9koYfgvXn51rjv+k6EkIZ
```

```
vagrant@ldap:~$ nano /tmp/reset-alice-password.ldif
vagrant@ldap:~$ cat /tmp/reset-alice-password.ldif
dn: uid=alice,ou=people,dc=example,dc=com
changetype: modify
replace: userPassword
userPassword: {SSHA}yi+TEhuDGbv9koYfgvXn51rjv+k6EkIZ
```

```
vagrant@ldap:~$ ldapmodify -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/reset-alice-password.ldif
Enter LDAP Password:
modifying entry "uid=alice,ou=people,dc=example,dc=com"
```


##############################################################################

Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> Get-ChildItem


    Directory: C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        09/12/2026     14:18                .vagrant
d-----        09/12/2026     14:18                avatars
d-----        09/12/2026     14:18                examples
-a----        09/12/2026     11:13            105 .gitignore
-a----        09/12/2026     14:25           2416 provision.sh
-a----        09/12/2026     11:13           1534 README.md
-a----        09/12/2026     11:33            615 Vagrantfile
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> Get-ChildItem .\avatars


    Directory: C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\avatars


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
-a----        09/12/2026     11:13           1976 avatar-0.jpg
-a----        09/12/2026     11:13           2099 avatar-1.jpg
-a----        09/12/2026     11:13           2047 avatar-2.jpg
-a----        09/12/2026     11:13           2237 avatar-3.jpg
-a----        09/12/2026     11:13           2306 avatar-4.jpg
-a----        09/12/2026     11:13           2042 avatar-5.jpg
-a----        09/12/2026     11:13           2068 avatar-6.jpg
-a----        09/12/2026     11:13           2268 avatar-7.jpg
-a----        09/12/2026     11:13        1452959 avatars.svg
-a----        09/12/2026     11:13            322 Makefile
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> Get-ChildItem .\avatars\avatar-*.jpg | Measure-Object


Count    : 8
Average  :
Sum      :
Maximum  :
Minimum  :
Property :
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Cloning VM...
==> default: Matching MAC address for NAT networking...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Setting the name of the VM: OpenLDAP_lab_default_1796827464368_55488
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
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
    default: C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab => /vagrant
==> default: Running provisioner: shell...
    default: Running: C:/Users/Admin/AppData/Local/Temp/vagrant-shell20261209-53200-1j5lwn.sh
    default: + config_organization_name=Example
    default: ++ hostname --fqdn
    default: + config_fqdn=ldap.example.com
    default: ++ hostname --domain
    default: + config_domain=example.com
    default: ++ echo example.com
    default: ++ sed 's/\./,dc=/g'
    default: + config_domain_dc=dc=example,dc=com
    default: + config_admin_dn=cn=admin,dc=example,dc=com
    default: + config_admin_password=vagrant
    default: + echo '127.0.0.1 ldap.example.com'
    default: + apt-get update
    default: Get:1 http://security.ubuntu.com/ubuntu jammy-security InRelease [129 kB]
    default: Hit:2 http://us.archive.ubuntu.com/ubuntu jammy InRelease
    default: Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates InRelease [128 kB]
    default: Get:4 http://us.archive.ubuntu.com/ubuntu jammy-backports InRelease [127 kB]
    default: Get:5 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 Packages[4,086 kB]
    default: Get:6 http://security.ubuntu.com/ubuntu jammy-security/main amd64 Packages [3,830 kB]
    default: Get:7 http://us.archive.ubuntu.com/ubuntu jammy-updates/main Translation-en[597 kB]
    default: Get:8 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted amd64 Packages [7,045 kB]
    default: Get:9 http://us.archive.ubuntu.com/ubuntu jammy-updates/restricted Translation-en [1,349 kB]
    default: Get:10 http://security.ubuntu.com/ubuntu jammy-security/main Translation-en[532 kB]
    default: Get:11 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe amd64 Packages [1,328 kB]
    default: Get:12 http://security.ubuntu.com/ubuntu jammy-security/restricted amd64 Packages [6,800 kB]
    default: Get:13 http://us.archive.ubuntu.com/ubuntu jammy-updates/universe Translation-en [341 kB]
    default: Get:14 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse amd64 Packages [86.3 kB]
    default: Get:15 http://us.archive.ubuntu.com/ubuntu jammy-updates/multiverse Translation-en [16.4 kB]
    default: Get:16 http://us.archive.ubuntu.com/ubuntu jammy-backports/main amd64 Packages [70.2 kB]
    default: Get:17 http://us.archive.ubuntu.com/ubuntu jammy-backports/main Translation-en [11.4 kB]
    default: Get:18 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe amd64 Packages [30.8 kB]
    default: Get:19 http://us.archive.ubuntu.com/ubuntu jammy-backports/universe Translation-en [16.9 kB]
    default: Get:20 http://security.ubuntu.com/ubuntu jammy-security/restricted Translation-en [1,303 kB]
    default: Get:21 http://security.ubuntu.com/ubuntu jammy-security/universe amd64 Packages [1,097 kB]
    default: Get:22 http://security.ubuntu.com/ubuntu jammy-security/universe Translation-en [254 kB]
    default: Get:23 http://security.ubuntu.com/ubuntu jammy-security/multiverse amd64 Packages [88.5 kB]
    default: Get:24 http://security.ubuntu.com/ubuntu jammy-security/multiverse Translation-en [13.9 kB]
    default: Fetched 29.3 MB in 39s (757 kB/s)
    default: Reading package lists...
    default: + apt-get install -y --no-install-recommends vim
    default: Reading package lists...
    default: Building dependency tree...
    default: Reading state information...
    default: The following additional packages will be installed:
    default:   vim-common vim-runtime vim-tiny
    default: Suggested packages:
    default:   ctags vim-doc vim-scripts indent
    default: The following packages will be upgraded:
    default:   vim vim-common vim-runtime vim-tiny
    default: 4 upgraded, 0 newly installed, 0 to remove and 216 not upgraded.
    default: Need to get 9,345 kB of archives.
    default: After this operation, 20.5 kB of additional disk space will be used.
    default: Get:1 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 vim amd64 2:8.2.3995-1ubuntu2.36 [1,733 kB]
    default: Get:2 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 vim-tinyamd64 2:8.2.3995-1ubuntu2.36 [707 kB]
    default: Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 vim-runtime all 2:8.2.3995-1ubuntu2.36 [6,824 kB]
    default: Get:4 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 vim-common all 2:8.2.3995-1ubuntu2.36 [81.5 kB]
    default: dpkg-preconfigure: unable to re-open stdin: No such file or directory
    default: Fetched 9,345 kB in 18s (520 kB/s)
(Reading database ... 45823 files and directories currently installed.)
    default: Preparing to unpack .../vim_2%3a8.2.3995-1ubuntu2.36_amd64.deb ...
    default: Unpacking vim (2:8.2.3995-1ubuntu2.36) over (2:8.2.3995-1ubuntu2.24) ...
    default: Preparing to unpack .../vim-tiny_2%3a8.2.3995-1ubuntu2.36_amd64.deb ...
    default: Unpacking vim-tiny (2:8.2.3995-1ubuntu2.36) over (2:8.2.3995-1ubuntu2.24) ...
    default: Preparing to unpack .../vim-runtime_2%3a8.2.3995-1ubuntu2.36_all.deb ...
    default: Unpacking vim-runtime (2:8.2.3995-1ubuntu2.36) over (2:8.2.3995-1ubuntu2.24) ...
    default: Preparing to unpack .../vim-common_2%3a8.2.3995-1ubuntu2.36_all.deb ...
    default: Unpacking vim-common (2:8.2.3995-1ubuntu2.36) over (2:8.2.3995-1ubuntu2.24)...
    default: Setting up vim-common (2:8.2.3995-1ubuntu2.36) ...
    default: Setting up vim-runtime (2:8.2.3995-1ubuntu2.36) ...
    default: Setting up vim (2:8.2.3995-1ubuntu2.36) ...
    default: Setting up vim-tiny (2:8.2.3995-1ubuntu2.36) ...
    default: Processing triggers for man-db (2.10.2-1) ...
    default:
    default: Running kernel seems to be up-to-date.
    default:
    default: No services need to be restarted.
    default:
    default: No containers need to be restarted.
    default:
    default: No user sessions are running outdated binaries.
    default:
    default: No VM guests are running outdated hypervisor (qemu) binaries on this host.
    default: + cat
    default: + debconf-set-selections
    default: + apt-get install -y --no-install-recommends slapd ldap-utils
    default: Reading package lists...
    default: Building dependency tree...
    default: Reading state information...
    default: The following additional packages will be installed:
    default:   libldap-2.5-0 libltdl7 libodbc2
    default: Suggested packages:
    default:   libsasl2-modules-gssapi-mit | libsasl2-modules-gssapi-heimdal
    default:   odbc-postgresql tdsodbc
    default: The following NEW packages will be installed:
    default:   ldap-utils libltdl7 libodbc2 slapd
    default: The following packages will be upgraded:
    default:   libldap-2.5-0
    default: 1 upgraded, 4 newly installed, 0 to remove and 215 not upgraded.
    default: Need to get 2,067 kB of archives.
    default: After this operation, 6,476 kB of additional disk space will be used.
    default: Get:1 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 libldap-2.5-0 amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [184 kB]
    default: Get:2 http://us.archive.ubuntu.com/ubuntu jammy/main amd64 libltdl7 amd64 2.4.6-15build2 [39.6 kB]
    default: Get:3 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 libodbc2amd64 2.3.9-5ubuntu0.1 [159 kB]
    default: Get:4 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 slapd amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [1,538 kB]
    default: Get:5 http://us.archive.ubuntu.com/ubuntu jammy-updates/main amd64 ldap-utils amd64 2.5.20+dfsg-0ubuntu0.22.04.1 [147 kB]
    default: dpkg-preconfigure: unable to re-open stdin: No such file or directory
    default: Fetched 2,067 kB in 3s (780 kB/s)
(Reading database ... 45823 files and directories currently installed.)
    default: Preparing to unpack .../libldap-2.5-0_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
    default: Unpacking libldap-2.5-0:amd64 (2.5.20+dfsg-0ubuntu0.22.04.1) over (2.5.19+dfsg-0ubuntu0.22.04.1) ...
    default: Selecting previously unselected package libltdl7:amd64.
    default: Preparing to unpack .../libltdl7_2.4.6-15build2_amd64.deb ...
    default: Unpacking libltdl7:amd64 (2.4.6-15build2) ...
    default: Selecting previously unselected package libodbc2:amd64.
    default: Preparing to unpack .../libodbc2_2.3.9-5ubuntu0.1_amd64.deb ...
    default: Unpacking libodbc2:amd64 (2.3.9-5ubuntu0.1) ...
    default: Selecting previously unselected package slapd.
    default: Preparing to unpack .../slapd_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
    default: Unpacking slapd (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default: Selecting previously unselected package ldap-utils.
    default: Preparing to unpack .../ldap-utils_2.5.20+dfsg-0ubuntu0.22.04.1_amd64.deb ...
    default: Unpacking ldap-utils (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default: Setting up libldap-2.5-0:amd64 (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default: Setting up libltdl7:amd64 (2.4.6-15build2) ...
    default: Setting up libodbc2:amd64 (2.3.9-5ubuntu0.1) ...
    default: Setting up slapd (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default:   Creating new user openldap... done.
    default:   Creating initial configuration... done.
    default:   Creating LDAP directory... done.
    default: Setting up ldap-utils (2.5.20+dfsg-0ubuntu0.22.04.1) ...
    default: Processing triggers for libc-bin (2.35-0ubuntu3.11) ...
    default: Processing triggers for ufw (0.36.1-4ubuntu0.1) ...
    default: Processing triggers for man-db (2.10.2-1) ...
    default:
    default: Running kernel seems to be up-to-date.
    default:
    default: Services to be restarted:
    default:  systemctl restart packagekit.service
    default:
    default: No containers need to be restarted.
    default:
    default: No user sessions are running outdated binaries.
    default:
    default: No VM guests are running outdated hypervisor (qemu) binaries on this host.
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: adding new entry "ou=people,dc=example,dc=com"
    default:
    default: + people=(alice bob carol dave eve frank grace henry)
    default: + for n in "${!people[@]}"
    default: + add_person 0 alice
    default: + local n=0
    default: + shift
    default: + local name=alice
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-0.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=alice,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 1 bob
    default: + local n=1
    default: + shift
    default: + local name=bob
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ sed 's,^, ,g'
    default: ++ base64 -w 66 /vagrant/avatars/avatar-1.jpg
    default: adding new entry "uid=bob,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 2 carol
    default: + local n=2
    default: + shift
    default: + local name=carol
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-2.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=carol,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 3 dave
    default: + local n=3
    default: + shift
    default: + local name=dave
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-3.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=dave,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 4 eve
    default: + local n=4
    default: + shift
    default: + local name=eve
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-4.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=eve,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 5 frank
    default: + local n=5
    default: + shift
    default: + local name=frank
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-5.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=frank,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 6 grace
    default: + local n=6
    default: + shift
    default: + local name=grace
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-6.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=grace,ou=people,dc=example,dc=com"
    default:
    default: + for n in "${!people[@]}"
    default: + add_person 7 henry
    default: + local n=7
    default: + shift
    default: + local name=henry
    default: + shift
    default: + ldapadd -D cn=admin,dc=example,dc=com -w vagrant
    default: ++ slappasswd -s password
    default: ++ base64 -w 66 /vagrant/avatars/avatar-7.jpg
    default: ++ sed 's,^, ,g'
    default: adding new entry "uid=henry,ou=people,dc=example,dc=com"
    default:
    default: + grep -v '^$'
    default: + ldapsearch -Q -LLL -Y EXTERNAL -H ldapi:/// -b cn=config dn
    default: dn: cn=config
    default: dn: cn=module{0},cn=config
    default: dn: cn=schema,cn=config
    default: dn: cn={0}core,cn=schema,cn=config
    default: dn: cn={1}cosine,cn=schema,cn=config
    default: dn: cn={2}nis,cn=schema,cn=config
    default: dn: cn={3}inetorgperson,cn=schema,cn=config
    default: dn: olcDatabase={-1}frontend,cn=config
    default: dn: olcDatabase={0}config,cn=config
    default: dn: olcDatabase={1}mdb,cn=config
    default: + grep -v '^$'
    default: + ldapsearch -x -LLL -b dc=example,dc=com dn
    default: dn: dc=example,dc=com
    default: dn: ou=people,dc=example,dc=com
    default: dn: uid=alice,ou=people,dc=example,dc=com
    default: dn: uid=bob,ou=people,dc=example,dc=com
    default: dn: uid=carol,ou=people,dc=example,dc=com
    default: dn: uid=dave,ou=people,dc=example,dc=com
    default: dn: uid=eve,ou=people,dc=example,dc=com
    default: dn: uid=frank,ou=people,dc=example,dc=com
    default: dn: uid=grace,ou=people,dc=example,dc=com
    default: dn: uid=henry,ou=people,dc=example,dc=com
    default: + ldapsearch -x -LLL -b dc=example,dc=com '(objectClass=person)' cn mail
    default: dn: uid=alice,ou=people,dc=example,dc=com
    default: mail: alice@example.com
    default: cn: alice doe
    default:
    default: dn: uid=bob,ou=people,dc=example,dc=com
    default: mail: bob@example.com
    default: cn: bob doe
    default:
    default: dn: uid=carol,ou=people,dc=example,dc=com
    default: mail: carol@example.com
    default: cn: carol doe
    default:
    default: dn: uid=dave,ou=people,dc=example,dc=com
    default: mail: dave@example.com
    default: cn: dave doe
    default:
    default: dn: uid=eve,ou=people,dc=example,dc=com
    default: mail: eve@example.com
    default: cn: eve doe
    default:
    default: dn: uid=frank,ou=people,dc=example,dc=com
    default: mail: frank@example.com
    default: cn: frank doe
    default:
    default: dn: uid=grace,ou=people,dc=example,dc=com
    default: mail: grace@example.com
    default: cn: grace doe
    default:
    default: dn: uid=henry,ou=people,dc=example,dc=com
    default: mail: henry@example.com
    default: cn: henry doe
    default:
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> vagrant ssh
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Wed Dec  9 02:49:35 PM UTC 2026

  System load:           0.72
  Usage of /:            16.0% of 30.34GB
  Memory usage:          26%
  Swap usage:            0%
  Processes:             161
  Users logged in:       0
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
```

```
vagrant@ldap:~$ sudo systemctl status slapd
● slapd.service - LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)
     Loaded: loaded (/etc/init.d/slapd; generated)
    Drop-In: /usr/lib/systemd/system/slapd.service.d
             └─slapd-remain-after-exit.conf
     Active: active (running) since Wed 2026-12-09 14:48:38 UTC; 1min 43s ago
       Docs: man:systemd-sysv-generator(8)
    Process: 2434 ExecStart=/etc/init.d/slapd start (code=exited, status=0/SUCCESS)
      Tasks: 4 (limit: 1011)
     Memory: 3.9M
        CPU: 292ms
     CGroup: /system.slice/slapd.service
             └─2441 /usr/sbin/slapd -h "ldap:/// ldapi:///" -g openldap -u openldap -F /etc/ldap/slapd.d

Dec 09 14:48:38 ldap systemd[1]: Starting LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)...
Dec 09 14:48:38 ldap slapd[2434]:  * Starting OpenLDAP slapd
Dec 09 14:48:38 ldap slapd[2440]: @(#) $OpenLDAP: slapd 2.5.20+dfsg-0ubuntu0.22.04.1 (Sep 24 2025 13:40:37) $
                                          Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Dec 09 14:48:38 ldap slapd[2441]: slapd starting
Dec 09 14:48:38 ldap slapd[2434]:    ...done.
Dec 09 14:48:38 ldap systemd[1]: Started LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol).
```

```
vagrant@ldap:~$ ldapsearch -x -LLL -b dc=example,dc=com dn
dn: dc=example,dc=com

dn: ou=people,dc=example,dc=com

dn: uid=alice,ou=people,dc=example,dc=com

dn: uid=bob,ou=people,dc=example,dc=com

dn: uid=carol,ou=people,dc=example,dc=com

dn: uid=dave,ou=people,dc=example,dc=com

dn: uid=eve,ou=people,dc=example,dc=com

dn: uid=frank,ou=people,dc=example,dc=com

dn: uid=grace,ou=people,dc=example,dc=com

dn: uid=henry,ou=people,dc=example,dc=com
```

```
vagrant@ldap:~$ ldapadd -x -D "cn=admin,dc=example,dc=com" -W <<'EOF'
dn: ou=groups,dc=example,dc=com
objectClass: organizationalUnit
ou: groups

dn: cn=IT_Admins,ou=groups,dc=example,dc=com
objectClass: groupOfNames
cn: IT_Admins
member: uid=alice,ou=people,dc=example,dc=com
member: uid=bob,ou=people,dc=example,dc=com

dn: cn=Staff,ou=groups,dc=example,dc=com
objectClass: groupOfNames
cn: Staff
member: uid=carol,ou=people,dc=example,dc=com
member: uid=dave,ou=people,dc=example,dc=com
member: uid=eve,ou=people,dc=example,dc=com
member: uid=frank,ou=people,dc=example,dc=com

dn: cn=Managers,ou=groups,dc=example,dc=com
objectClass: groupOfNames
cn: Managers
member: uid=grace,ou=people,dc=example,dc=com
member: uid=henry,ou=people,dc=example,dc=com
EOF
Enter LDAP Password:
adding new entry "ou=groups,dc=example,dc=com"

adding new entry "cn=IT_Admins,ou=groups,dc=example,dc=com"

adding new entry "cn=Staff,ou=groups,dc=example,dc=com"

adding new entry "cn=Managers,ou=groups,dc=example,dc=com"
```

```
vagrant@ldap:~$ ldapsearch -x -LLL -b "ou=groups,dc=example,dc=com" "(objectClass=groupOfNames)" cn member
dn: cn=IT_Admins,ou=groups,dc=example,dc=com
cn: IT_Admins
member: uid=alice,ou=people,dc=example,dc=com
member: uid=bob,ou=people,dc=example,dc=com

dn: cn=Staff,ou=groups,dc=example,dc=com
cn: Staff
member: uid=carol,ou=people,dc=example,dc=com
member: uid=dave,ou=people,dc=example,dc=com
member: uid=eve,ou=people,dc=example,dc=com
member: uid=frank,ou=people,dc=example,dc=com

dn: cn=Managers,ou=groups,dc=example,dc=com
cn: Managers
member: uid=grace,ou=people,dc=example,dc=com
member: uid=henry,ou=people,dc=example,dc=com
```

```
vagrant@ldap:~$ sudo nano /tmp/posix-users.ldif
vagrant@ldap:~$ ldapmodify -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/posix-users.ldif
Enter LDAP Password:
modifying entry "uid=alice,ou=people,dc=example,dc=com"

modifying entry "uid=bob,ou=people,dc=example,dc=com"

modifying entry "uid=carol,ou=people,dc=example,dc=com"

modifying entry "uid=dave,ou=people,dc=example,dc=com"

modifying entry "uid=eve,ou=people,dc=example,dc=com"

modifying entry "uid=frank,ou=people,dc=example,dc=com"

modifying entry "uid=grace,ou=people,dc=example,dc=com"

modifying entry "uid=henry,ou=people,dc=example,dc=com"
```

```
vagrant@ldap:~$ sudo nano /tmp/posix-groups.ldif
vagrant@ldap:~$ ldapadd -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/posix-groups.ldif
Enter LDAP Password:
adding new entry "ou=linuxgroups,dc=example,dc=com"

adding new entry "cn=IT_Admins,ou=linuxgroups,dc=example,dc=com"

adding new entry "cn=Staff,ou=linuxgroups,dc=example,dc=com"

adding new entry "cn=Managers,ou=linuxgroups,dc=example,dc=com"
```

```
vagrant@ldap:~$ cat /tmp/posix-users.ldif
dn: uid=alice,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10001
-
add: gidNumber
gidNumber: 5001
-
add: homeDirectory
homeDirectory: /home/alice
-
add: loginShell
loginShell: /bin/bash

dn: uid=bob,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10002
-
add: gidNumber
gidNumber: 5001
-
add: homeDirectory
homeDirectory: /home/bob
-
add: loginShell
loginShell: /bin/bash

dn: uid=carol,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10003
-
add: gidNumber
gidNumber: 5002
-
add: homeDirectory
homeDirectory: /home/carol
-
add: loginShell
loginShell: /bin/bash

dn: uid=dave,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10004
-
add: gidNumber
gidNumber: 5002
-
add: homeDirectory
homeDirectory: /home/dave
-
add: loginShell
loginShell: /bin/bash

dn: uid=eve,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10005
-
add: gidNumber
gidNumber: 5002
-
add: homeDirectory
homeDirectory: /home/eve
-
add: loginShell
loginShell: /bin/bash

dn: uid=frank,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10006
-
add: gidNumber
gidNumber: 5002
-
add: homeDirectory
homeDirectory: /home/frank
-
add: loginShell
loginShell: /bin/bash

dn: uid=grace,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10007
-
add: gidNumber
gidNumber: 5003
-
add: homeDirectory
homeDirectory: /home/grace
-
add: loginShell
loginShell: /bin/bash

dn: uid=henry,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: extensibleObject
-
add: uidNumber
uidNumber: 10008
-
add: gidNumber
gidNumber: 5003
-
add: homeDirectory
homeDirectory: /home/henry
-
add: loginShell
loginShell: /bin/bash
```

```
vagrant@ldap:~$ cat /tmp/posix-groups.ldif
dn: ou=linuxgroups,dc=example,dc=com
objectClass: organizationalUnit
ou: linuxgroups

dn: cn=IT_Admins,ou=linuxgroups,dc=example,dc=com
objectClass: posixGroup
cn: IT_Admins
gidNumber: 5001
memberUid: alice
memberUid: bob

dn: cn=Staff,ou=linuxgroups,dc=example,dc=com
objectClass: posixGroup
cn: Staff
gidNumber: 5002
memberUid: carol
memberUid: dave
memberUid: eve
memberUid: frank

dn: cn=Managers,ou=linuxgroups,dc=example,dc=com
objectClass: posixGroup
cn: Managers
gidNumber: 5003
memberUid: grace
memberUid: henry
```

```
vagrant@ldap:~$ nano /tmp/add-posixaccount.ldif
vagrant@ldap:~$ cat /tmp/add-posixaccount.ldif
dn: uid=alice,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=bob,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=carol,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=dave,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=eve,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=frank,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=grace,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount

dn: uid=henry,ou=people,dc=example,dc=com
changetype: modify
add: objectClass
objectClass: posixAccount
```

```
vagrant@ldap:~$ ldapmodify -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/add-posixaccount.ldif
Enter LDAP Password:
modifying entry "uid=alice,ou=people,dc=example,dc=com"

modifying entry "uid=bob,ou=people,dc=example,dc=com"

modifying entry "uid=carol,ou=people,dc=example,dc=com"

modifying entry "uid=dave,ou=people,dc=example,dc=com"

modifying entry "uid=eve,ou=people,dc=example,dc=com"

modifying entry "uid=frank,ou=people,dc=example,dc=com"

modifying entry "uid=grace,ou=people,dc=example,dc=com"

modifying entry "uid=henry,ou=people,dc=example,dc=com"
```

```
vagrant@ldap:~$ sudo slappasswd
New password:
Re-enter new password:
```

```
vagrant@ldap:~$ sudo slappasswd
New password:
Re-enter new password:
Password verification failed.
```

```
vagrant@ldap:~$ sudo slappasswd
New password:
Re-enter new password:
{SSHA}yi+TEhuDGbv9koYfgvXn51rjv+k6EkIZ
```

```
vagrant@ldap:~$ nano /tmp/reset-alice-password.ldif
vagrant@ldap:~$ cat /tmp/reset-alice-password.ldif
dn: uid=alice,ou=people,dc=example,dc=com
changetype: modify
replace: userPassword
userPassword: {SSHA}yi+TEhuDGbv9koYfgvXn51rjv+k6EkIZ
```

```
vagrant@ldap:~$ ldapmodify -x -D "cn=admin,dc=example,dc=com" -W -f /tmp/reset-alice-password.ldif
Enter LDAP Password:
modifying entry "uid=alice,ou=people,dc=example,dc=com"
```

```
vagrant@ldap:~$ Connection to 127.0.0.1 closed by remote host.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Resuming suspended VM...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
Timed out while waiting for the machine to boot. This means that
Vagrant was unable to communicate with the guest machine within
the configured ("config.vm.boot_timeout" value) time period.

If you look above, you should be able to see the error(s) that
Vagrant had when attempting to connect to the machine. These errors
are usually good hints as to what may be wrong.

If you're using a custom box, make sure that networking is properly
working and you're able to connect to the machine. It is a common
problem that networking isn't setup properly in these boxes.
Verify that authentication configurations are also setup properly,
as well.

If the box appears to be booting properly, you may want to increase
the timeout ("config.vm.boot_timeout") value.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> vagrant ssh
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> vagrant status
Current machine states:

default                   running (virtualbox)

The VM is running. To stop this VM, you can run `vagrant halt` to
shut it down forcefully, or you can run `vagrant suspend` to simply
suspend the virtual machine. In either case, to restart it again,
simply run `vagrant up`.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab> cd "C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server"
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: This machine used to live in C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab but it's now at C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab/OpenLDAP_server.
==> default: Depending on your current provider you may need to change the name of
==> default: the machine to run it as a different machine.
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Machine already provisioned. Run `vagrant provision` or use the `--provision`
==> default: flag to force provisioning. Provisioners marked to run always will still run.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant halt
==> default: Attempting graceful shutdown of VM...
    default: Guest communication could not be established! This is usually because
    default: SSH is not running, the authentication information was changed,
    default: or some other networking issue. Vagrant will force halt, if
    default: capable.
==> default: Forcing shutdown of VM...
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Clearing any previously set forwarded ports...
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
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
    default: C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab/OpenLDAP_server => /vagrant
==> default: Machine already provisioned. Run `vagrant provision` or use the `--provision`
==> default: flag to force provisioning. Provisioners marked to run always will still run.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant halt
==> default: Attempting graceful shutdown of VM...
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant global-status --prune
id       name    provider   state    directory
-------------------------------------------------------------------------------------------------------------------------------------------
df4fdaf  default virtualbox poweroff C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/session9/vagrant-opnsense
befef2c  default virtualbox poweroff C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/session10/gns3-vm
eba60d8  default virtualbox running  C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab/OpenLDAP_client

The above shows information about all known Vagrant environments
on this machine. This data is cached and may not be completely
up-to-date (use "vagrant global-status --prune" to prune invalid
entries). To interact with any of the machines, you can go to that
directory and run Vagrant, or you can use the ID directly with
Vagrant commands from any directory. For example:
"vagrant destroy 1a2b3c4d"
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Clearing any previously set forwarded ports...
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
    default: Warning: Connection reset. Retrying...
    default: Warning: Connection aborted. Retrying...
    default: Warning: Connection reset. Retrying...
==> default: Machine booted and ready!
==> default: Checking for guest additions in VM...
==> default: Setting hostname...
==> default: Configuring and enabling network interfaces...
==> default: Mounting shared folders...
    default: C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab/OpenLDAP_server => /vagrant
==> default: Machine already provisioned. Run `vagrant provision` or use the `--provision`
==> default: flag to force provisioning. Provisioners marked to run always will still run.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant ssh
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Dec 10 07:53:03 AM UTC 2026

  System load:           0.23
  Usage of /:            16.1% of 30.34GB
  Memory usage:          23%
  Swap usage:            0%
  Processes:             143
  Users logged in:       0
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
Last login: Wed Dec  9 14:59:20 2026 from 10.0.2.2
vagrant@ldap:~$
```

######################################################################################################

Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

Loading personal and system profiles took 560ms.

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Checking if box 'bento/ubuntu-22.04' version '202510.26.0' is up to date...
==> default: Clearing any previously set forwarded ports...
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
    default: Warning: Connection reset. Retrying...
    default: Warning: Connection aborted. Retrying...
    default: Warning: Connection aborted. Retrying...
    default: Warning: Connection reset. Retrying...
==> default: Machine booted and ready!
==> default: Checking for guest additions in VM...
==> default: Setting hostname...
==> default: Configuring and enabling network interfaces...
==> default: Mounting shared folders...
    default: C:/devel/gitrepos/COM511_Network_Systems_Automation/myPracticeCourseWork/OpenLDAP_lab/OpenLDAP_server => /vagrant
==> default: Machine already provisioned. Run `vagrant provision` or use the `--provision`
==> default: flag to force provisioning. Provisioners marked to run always will still run.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server> vagrant ssh
Welcome to Ubuntu 22.04.5 LTS (GNU/Linux 5.15.0-160-generic x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Thu Dec 10 08:17:26 AM UTC 2026

  System load:           1.85
  Usage of /:            16.1% of 30.34GB
  Memory usage:          24%
  Swap usage:            0%
  Processes:             163
  Users logged in:       0
  IPv4 address for eth0: 10.0.2.15
  IPv6 address for eth0: fd17:625c:f037:2:a00:27ff:fe16:ddef


This system is built by the Bento project by Chef Software
More information can be found at https://github.com/chef/bento

Use of this system is acceptance of the OS vendor EULA and License Agreements.
Last login: Thu Dec 10 07:53:09 2026 from 10.0.2.2
```

```
vagrant@ldap:~$ sudo systemctl status slapd
● slapd.service - LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)
     Loaded: loaded (/etc/init.d/slapd; generated)
    Drop-In: /usr/lib/systemd/system/slapd.service.d
             └─slapd-remain-after-exit.conf
     Active: active (running) since Thu 2026-12-10 08:17:23 UTC; 1min 46s ago
       Docs: man:systemd-sysv-generator(8)
      Tasks: 5 (limit: 1011)
     Memory: 9.8M
        CPU: 485ms
     CGroup: /system.slice/slapd.service
             └─756 /usr/sbin/slapd -h "ldap:/// ldapi:///" -g openldap -u openldap -F /etc/ldap/slapd.d

Dec 10 08:17:20 ldap systemd[1]: Starting LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)...
Dec 10 08:17:21 ldap slapd[672]:  * Starting OpenLDAP slapd
Dec 10 08:17:22 ldap slapd[716]: @(#) $OpenLDAP: slapd 2.5.20+dfsg-0ubuntu0.22.04.1 (Sep 24 2025 13:40:37) $
                                         Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Dec 10 08:17:23 ldap slapd[756]: slapd starting
Dec 10 08:17:23 ldap slapd[672]:    ...done.
Dec 10 08:17:23 ldap systemd[1]: Started LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol).
Dec 10 08:17:51 ldap slapd[756]: get_filter: conn 1000 unknown attribute type=sudoHost (17)
Dec 10 08:17:51 ldap slapd[756]: get_ssa: conn 1000 unknown attribute type=sudoHost (17)
vagrant@ldap:~$ sudo systemctl status sssd
Unit sssd.service could not be found.
```

```
vagrant@ldap:~$ hostname -I
10.0.2.15 192.168.33.253 fd17:625c:f037:2:a00:27ff:fe16:ddef
vagrant@ldap:~$ sudo slapcat -n 0 | grep -i olcTLS
```

```
vagrant@ldap:~$ sudo ss -ltnp | grep ':389'

LISTEN 0      2048         0.0.0.0:389       0.0.0.0:*    users:(("slapd",pid=756,fd=8))
LISTEN 0      2048            [::]:389          [::]:*    users:(("slapd",pid=756,fd=9))
```

```
vagrant@ldap:~$ openssl version
OpenSSL 3.0.2 15 Mar 2022 (Library: OpenSSL 3.0.2 15 Mar 2022)
```

```
vagrant@ldap:~$ sudo mkdir -p /etc/ldap/tls
vagrant@ldap:~$ sudo chown openldap:openldap /etc/ldap/tls
vagrant@ldap:~$ sudo chmod 750 /etc/ldap/tls
```

```
vagrant@ldap:~$ sudo openssl req -x509 -new -nodes \
  -keyout /etc/ldap/tls/ca.key \
  -out /etc/ldap/tls/ca.crt \
  -days 365 \
  -newkey rsa:4096 \
  -sha256 \
  -subj "/CN=OpenLDAP Lab CA"
...+....+...........+...+.+...+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*...+...+....+......+......+.....+...+.+..+....+...+...+........+......+.+.....+.......+..+...+.+......+.....+..........+......+..+...+....+......+..+......+.+........+.+.....+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*.+...+...........+...+.......+......+...............+..+..................+....+...+..+..........+...........+...+....+..+.+.........+........+......+...................+..+.+...+...........+...+...+............+......+..........+............+............+..+....+......+........+.+.....+......+...+.+.....+.+.....+.........+.+...+...........+.......+............+...+...+..............+.............+.........+........+.......+.....+...+...+............+..................+...+....+..+...+...............+......+.......+..+................+...........+......+...+.+...+........+.............+.........+..+......+.............+.........+...+........+.+.........+.....+......................+........+......................+..+...+..................+....+......+.....+....+..+...............+...+......+.+.....+...+..........+..+......+...+..........+...........+......+....+...........+.........................+..............+.+............+........+...+....+..+...+.+...............+..............+............+...+.+...............+........................+...+........+.....................+........................+.........+.............+..+.............+..+............+......+...................+...+..+....+.........+...+........+....+..................+..+.+......+...+...+..+......+.+.....+......+..........+..+...+............+.+.....+.......+.....+....+......+..+.............+..+............+...+...+.......+........+...+....+..+...................+..............+...+.......+...+..............+.+...+..............+.......+......+...+.............................+...+............+.+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
............+...+..+...+..........+.....+...+......+.............+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*.+...+..+.......+...+...+..+..................+.+...+........+....+...+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*......+..+......+......+......+.......+........+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-----
```

```
vagrant@ldap:~$ sudo chown root:root /etc/ldap/tls/ca.key
vagrant@ldap:~$ sudo chmod 600 /etc/ldap/tls/ca.key
```

```
vagrant@ldap:~$ sudo openssl req -new \
  -newkey rsa:2048 -nodes \
  -keyout /etc/ldap/tls/ldap.key \
  -out /etc/ldap/tls/ldap.csr \
  -subj "/CN=ldap"
...+.+...+...+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*.............+..+.+......+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*......+.....+....+......+.........+.....+...+...+.........+.+.....+.......+.........+.........+..+.......+..+.+..+...+..........+............+...+..+.+..+............+.+......+...+...........+.+...+.....+.......+........+.+..............+..........+........+.......+..+..........+...........+....+......+........+...............+.+.....+.+.....+...+.+.....+.+............+........+............+.+.........+.....+......+....+...+.........+...+...+...+.....+......+....+..+....+...+...+.....+....+......+...+..+...+......+.+.........+...........+.............+..+.........+.+........+......+...+...+...+.......+..............+.+............+............+.....+....+.....+.+...+...+...+.....+.+........+.+.....+.........+...............+......+.......+...+.........+.....................+..+....+.........+..+....+...+...+..+.............+..+.......+...+...........+............+.........+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
...+.+........+..........+......+...........+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*...+.+.....+.+............+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++*....+.+...+........+..........+...+..............+...+.......+...............+...+.....+...+......+.+..+......+.... .....+..+...+......+...+.............+...+..+...+....+..+...+................+......+......+..+......+.......+.........+.....+...............................+...+...........+......+....+...+......+......+..............+.+...+............+........+.+.....+.......+..+.......+......+..............+...+.+..+.......+.....+.......+...+........+...+.+...+..+...+.+.................+...+.......+............+...+.....+.........+.+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-----
```

```
vagrant@ldap:~$ sudo chown openldap:openldap /etc/ldap/tls/ldap.key
vagrant@ldap:~$ sudo chmod 600 /etc/ldap/tls/ldap.key
```

```
vagrant@ldap:~$ sudo openssl x509 -req \
  -in /etc/ldap/tls/ldap.csr \
  -CA /etc/ldap/tls/ca.crt \
  -CAkey /etc/ldap/tls/ca.key \
  -CAcreateserial \
  -out /etc/ldap/tls/ldap.crt \
  -days 365 \
  -sha256 \
  -extfile <(printf "subjectAltName=IP:192.168.33.253,DNS:ldap")
Can't open "/dev/fd/63" for reading, No such file or directory
4047E9D9017F0000:error:80000002:system library:BIO_new_file:No such file or directory:../crypto/bio/bss_file.c:67:calling fopen(/dev/fd/63, r)
4047E9D9017F0000:error:10000080:BIO routines:BIO_new_file:no such file:../crypto/bio/bss_file.c:75:
```

```
vagrant@ldap:~$ sudo cat /etc/ldap/tls/extensions.cnf
subjectAltName = IP:192.168.33.253,DNS:ldap
```

```
vagrant@ldap:~$ sudo openssl x509 -req \
  -in /etc/ldap/tls/ldap.csr \
  -CA /etc/ldap/tls/ca.crt \
  -CAkey /etc/ldap/tls/ca.key \
  -CAcreateserial \
  -out /etc/ldap/tls/ldap.crt \
  -days 365 \
  -sha256 \
  -extfile /etc/ldap/tls/extensions.cnf
Certificate request self-signature ok
subject=CN = ldap
```

```
vagrant@ldap:~$ openssl x509 -in /etc/ldap/tls/ldap.crt -noout -subject -issuer -ext subjectAltName
Could not open file or uri for loading certificate from /etc/ldap/tls/ldap.crt
40179758887F0000:error:16000069:STORE routines:ossl_store_get0_loader_int:unregistered scheme:../crypto/store/store_register.c:237:scheme=file
40179758887F0000:error:8000000D:system library:file_open:Permission denied:../providers/implementations/storemgmt/file_store.c:267:calling stat(/etc/ldap/tls/ldap.crt)
Unable to load certificate
```

```
vagrant@ldap:~$ sudo openssl x509 -in /etc/ldap/tls/ldap.crt -noout -subject -issuer -ext subjectAltName
subject=CN = ldap
issuer=CN = OpenLDAP Lab CA
X509v3 Subject Alternative Name:
    IP Address:192.168.33.253, DNS:ldap
```

```
vagrant@ldap:~$ sudo ldapmodify -Y EXTERNAL -H ldapi:///
SASL/EXTERNAL authentication started
SASL username: gidNumber=0+uidNumber=0,cn=peercred,cn=external,cn=auth
SASL SSF: 0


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
modifying entry "cn=config"
```

```
vagrant@ldap:~$ sudo systemctl restart slapd
```

```
vagrant@ldap:~$ sudo systemctl status slapd --no-pager
● slapd.service - LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)
     Loaded: loaded (/etc/init.d/slapd; generated)
    Drop-In: /usr/lib/systemd/system/slapd.service.d
             └─slapd-remain-after-exit.conf
     Active: active (running) since Thu 2026-12-10 08:42:25 UTC; 6s ago
       Docs: man:systemd-sysv-generator(8)
    Process: 1736 ExecStart=/etc/init.d/slapd start (code=exited, status=0/SUCCESS)
      Tasks: 3 (limit: 1011)
     Memory: 3.3M
        CPU: 238ms
     CGroup: /system.slice/slapd.service
             └─1744 /usr/sbin/slapd -h "ldap:/// ldapi:///" -g openldap -u openldap -F /etc/ldap/slapd.d

Dec 10 08:42:25 ldap systemd[1]: Starting LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol)...
Dec 10 08:42:25 ldap slapd[1736]:  * Starting OpenLDAP slapd
Dec 10 08:42:25 ldap slapd[1743]: @(#) $OpenLDAP: slapd 2.5.20+dfsg-0ubuntu0.22.04.1 (Sep 24 2025 13:40:37) $
                                          Ubuntu Developers <ubuntu-devel-discuss@lists.ubuntu.com>
Dec 10 08:42:25 ldap slapd[1744]: slapd starting
Dec 10 08:42:25 ldap slapd[1736]:    ...done.
Dec 10 08:42:25 ldap systemd[1]: Started LSB: OpenLDAP standalone server (Lightweight Directory Access Protocol).
```

```
vagrant@ldap:~$ LDAPTLS_CACERT=/etc/ldap/tls/ca.crt ldapwhoami -x -ZZ -H ldap://192.168.33.253
ldap_start_tls: Connect error (-11)
```

```
vagrant@ldap:~$ sudo ls -ld /etc/ldap/tls
drwxr-x--- 2 openldap openldap 4096 Dec 10 08:40 /etc/ldap/tls
```

```
vagrant@ldap:~$ sudo ls -l /etc/ldap/tls
total 24
-rw-r--r-- 1 root     root     1822 Dec 10 08:37 ca.crt
-rw------- 1 root     root     3268 Dec 10 08:37 ca.key
-rw-r--r-- 1 root     root       44 Dec 10 08:40 extensions.cnf
-rw-r--r-- 1 root     root     1468 Dec 10 08:40 ldap.crt
-rw-r--r-- 1 root     root      883 Dec 10 08:39 ldap.csr
-rw------- 1 openldap openldap 1704 Dec 10 08:39 ldap.key
```

```
vagrant@ldap:~$ sudo env LDAPTLS_CACERT=/etc/ldap/tls/ca.crt ldapwhoami -x -ZZ -H ldap://192.168.33.253
anonymous
```

```
vagrant@ldap:~$ sudo cp /etc/ldap/tls/ca.crt /tmp/ldap-lab-ca.crt
```

```
vagrant@ldap:~$ sudo chmod 644 /tmp/ldap-lab-ca.crt
```

```
vagrant@ldap:~$ scp /tmp/ldap-lab-ca.crt vagrant@192.168.33.254:/tmp/


ssh: connect to host 192.168.33.254 port 22: No route to host
lost connection
```

```
vagrant@ldap:~$ scp /tmp/ldap-lab-ca.crt vagrant@192.168.33.10:/tmp/
The authenticity of host '192.168.33.10 (192.168.33.10)' can't be established.
ED25519 key fingerprint is SHA256:CifvuKnCFUxaTaHjJPvXJRQcfQVeROGRu5rhIY1FQYs.
This key is not known by any other names
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added '192.168.33.10' (ED25519) to the list of known hosts.
vagrant@192.168.33.10's password:
ldap-lab-ca.crt                                                                       100% 1822   211.5KB/s   00:00
```

```
vagrant@ldap:~$ exit
logout
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\OpenLDAP_lab\OpenLDAP_server>
```