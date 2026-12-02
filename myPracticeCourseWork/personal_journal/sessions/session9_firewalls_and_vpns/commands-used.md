Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

Loading personal and system profiles took 600ms.

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session9\vagrant-opnsense> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: You assigned a static IP ending in ".1" or ":1" to this machine.
==> default: This is very often used by the router and can cause the
==> default: network to not work properly. If the network doesn't work
==> default: properly, try changing this IP.
==> default: Importing base box 'punktde/freebsd-141-ufs'...
==> default: Matching MAC address for NAT networking...
==> default: You assigned a static IP ending in ".1" or ":1" to this machine.
==> default: This is very often used by the router and can cause the
==> default: network to not work properly. If the network doesn't work
==> default: properly, try changing this IP.
==> default: Checking if box 'punktde/freebsd-141-ufs' version '14.1.4' is up to date...
==> default: Setting the name of the VM: vagrant-opnsense_default_1795625769232_70062
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
    default: Adapter 3: intnet
==> default: Forwarding ports...
    default: 1194 (guest) => 1194 (host) (adapter 1)
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
    default: Warning: Connection reset. Retrying...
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
    default: The guest additions on this VM do not match the installed version of
    default: VirtualBox! In most cases this is fine, but in rare cases it can
    default: prevent things such as shared folders from working properly. If you see
    default: shared folder errors, please make sure the guest additions within the
    default: virtual machine match the version of VirtualBox you have installed on
    default: your host and reload your VM.
    default:
    default: Guest Additions Version: 6.1.50
    default: VirtualBox Version: 7.2
==> default: Configuring and enabling network interfaces...
==> default: Running provisioner: file...
    default: files => files
==> default: Running provisioner: shell...
    default: Running: inline script
    default: opnsense-bootstrap.sh                                 5228  B 6954 kBps    00s
    default: This utility will attempt to turn this installation into the latest
    default: OPNsense 24.7 release.  All packages will be deleted, the base
    default: system and kernel will be replaced, and if all went well the system
    default: will automatically reboot.
    default:
    default: fetch: https://github.com/opnsense/core/archive/stable/24.7.tar.gz: size of remote file is not known
    default: /tmp/opnsense-bootstrap/core.tar.gz                   7711 kB 1198 kBps    07s
    default: pkg: 12 packages installed
    default: Checking integrity... done (0 conflicting)
    default: Deinstallation has been requested for the following 12 packages (of 0 packages in the universe):
    default:
    default: Installed packages to be REMOVED:
    default:    bash: 5.2.26_1
    default:    ca_root_nss: 3.93_2
    default:    gettext-runtime: 0.22.5
    default:    indexinfo: 0.3.1
    default:    libffi: 3.4.6
    default:    mpdecimal: 4.0.0
    default:    pkg: 1.21.3
    default:    python3: 3_4
    default:    python311: 3.11.9
    default:    readline: 8.2.10
    default:    sudo: 1.9.15p5_4
    default:    virtualbox-ose-additions-nox11: 6.1.50
    default:
    default: Number of packages to be removed: 12
    default:
    default: The operation will free 274 MiB.
    default: [1/12] Deinstalling python3-3_4...
    default: [1/12] Deleting files for python3-3_4: ....... done
    default: [2/12] Deinstalling sudo-1.9.15p5_4...
    default: [2/12] Deleting files for sudo-1.9.15p5_4: .......... done
    default: [3/12] Deinstalling bash-5.2.26_1...
    default: [3/12] Deleting files for bash-5.2.26_1: .......... done
    default: [4/12] Deinstalling python311-3.11.9...
    default: [4/12] Deleting files for python311-3.11.9: .......... done
    default: [5/12] Deinstalling libffi-3.4.6...
    default: [5/12] Deleting files for libffi-3.4.6: .......... done
    default: [6/12] Deinstalling readline-8.2.10...
    default: [6/12] Deleting files for readline-8.2.10: .......... done
    default: [7/12] Deinstalling gettext-runtime-0.22.5...
    default: [7/12] Deleting files for gettext-runtime-0.22.5: .......... done
    default: [8/12] Deinstalling pkg-1.21.3...
    default: [8/12] Deleting files for pkg-1.21.3: .......... done
    default: [9/12] Deinstalling indexinfo-0.3.1...
    default: [9/12] Deleting files for indexinfo-0.3.1: .... done
    default: [10/12] Deinstalling mpdecimal-4.0.0...
    default: [10/12] Deleting files for mpdecimal-4.0.0: .......... done
    default: [11/12] Deinstalling virtualbox-ose-additions-nox11-6.1.50...
    default: [11/12] Deleting files for virtualbox-ose-additions-nox11-6.1.50: .......... done
    default: [12/12] Deinstalling ca_root_nss-3.93_2...
    default: [12/12] Deleting files for ca_root_nss-3.93_2: ....... done
    default: Scanning /usr/share/certs/untrusted for certificates...
    default: Scanning /usr/share/certs/trusted for certificates...
    default: Scanning /usr/local/share/certs for certificates...
    default: You may need to manually remove /usr/local/etc/sudoers if it is no longer needed.
    default: make: "/tmp/opnsense-bootstrap/core-stable-24.7/Makefile" line 34: warning: Cannot build without CORE_PHP set
    default: make: "/tmp/opnsense-bootstrap/core-stable-24.7/Makefile" line 34: warning: Cannot build without CORE_PYTHON set
    default: make: "/tmp/opnsense-bootstrap/core-stable-24.7/Makefile" line 34: warning: Cannot build without CORE_PHP set
    default: make: "/tmp/opnsense-bootstrap/core-stable-24.7/Makefile" line 34: warning: Cannot build without CORE_PYTHON set
    default: Installing pkg-1.19.2_5...
    default: Extracting pkg-1.19.2_5: .......... done
    default: Bootstrapping pkg from https://pkg.opnsense.org/FreeBSD:14:amd64/24.7/latest, please wait...
    default: Verifying signature with trusted certificate pkg.opnsense.org.20240611... done
    default: Updating OPNsense repository catalogue...
    default: Fetching meta.conf: . done
    default: Fetching packagesite.pkg: .......... done
    default: Processing entries: .......... done
    default: OPNsense repository update completed. 869 packages processed.
    default: All repositories are up to date.
    default: Updating database digests format: . done
    default: The following 171 package(s) will be affected (of 0 checked):
    default:
    default: New packages to be INSTALLED:
    default:    beep: 1.0_2
    default:    boost-libs: 1.86.0_1
    default:    brotli: 1.1.0,1
    default:    ca_root_nss: 3.104
    default:    choparp: 20150613_1
    default:    cpdup: 1.22_1
    default:    cpustats: 0.1
    default:    curl: 8.11.1_1
    default:    cyrus-sasl: 2.1.28_5
    default:    cyrus-sasl-gssapi: 2.1.28
    default:    dhcp6c: 20241008
    default:    dhcrelay: 1.0
    default:    dnsmasq: 2.90_4,1
    default:    dpinger: 3.3
    default:    e2fsprogs-libuuid: 1.47.2
    default:    easy-rsa: 3.2.1_1,1
    default:    expat: 2.6.4
    default:    expiretable: 0.6_3
    default:    filterlog: 0.7_1
    default:    flock: 2.37.2_1
    default:    flowd: 0.9.1_5
    default:    gettext-runtime: 0.23.1
    default:    glib: 2.80.5_1,2
    default:    gmp: 6.3.0
    default:    hostapd: 2.11_1
    default:    hyperscan: 5.4.2
    default:    icu: 74.2_1,1
    default:    ifinfo: 13.0_1
    default:    iftop: 1.0.p4_1
    default:    indexinfo: 0.3.1
    default:    isc-dhcp44-server: 4.4.3P1_2
    default:    ivykis: 0.43.2
    default:    jansson: 2.14
    default:    json-c: 0.18
    default:    kea: 2.6.1_2
    default:    krb5: 1.21.3
    default:    ldns: 1.8.4
    default:    libargon2: 20190702_1
    default:    libcbor: 0.11.0
    default:    libcjson: 1.7.18_2
    default:    libedit: 3.1.20240808,1
    default:    libevent: 2.1.12
    default:    libffi: 3.4.6
    default:    libfido2: 1.15.0
    default:    libiconv: 1.17_1
    default:    libidn2: 2.3.7
    default:    libltdl: 2.5.4
    default:    liblz4: 1.10.0,1
    default:    libmcrypt: 2.5.8_4
    default:    libnet: 1.3,1
    default:    libnghttp2: 1.64.0
    default:    libpfctl: 0.15
    default:    libpsl: 0.21.5_1
    default:    libsodium: 1.0.19
    default:    libucl: 0.9.2
    default:    libunistring: 1.2
    default:    libxml2: 2.11.9
    default:    libyaml: 0.2.5
    default:    lighttpd: 1.4.76_1
    default:    log4cplus: 2.1.2
    default:    lzo2: 2.10_1
    default:    monit: 5.34.3
    default:    mpd5: 5.9_18
    default:    mpdecimal: 4.0.0
    default:    nettle: 3.10.1
    default:    nspr: 4.36
    default:    nss: 3.107
    default:    ntp: 4.2.8p18_1
    default:    oniguruma: 6.9.10
    default:    openldap26-client: 2.6.9
    default:    openssh-portable: 9.9.p1_1,1
    default:    openssl: 3.0.15_1,1
    default:    openvpn: 2.6.13
    default:    opnsense: 24.7.12_4
    default:    opnsense-installer: 24.7
    default:    opnsense-lang: 24.7.8
    default:    opnsense-update: 24.7.12
    default:    pam_opnsense: 24.1
    default:    pcre2: 10.43
    default:    perl5: 5.36.3_2
    default:    pftop: 0.10_1
    default:    php82: 8.2.27
    default:    php82-ctype: 8.2.27
    default:    php82-curl: 8.2.27
    default:    php82-dom: 8.2.27
    default:    php82-filter: 8.2.27
    default:    php82-gettext: 8.2.27
    default:    php82-google-api-php-client: 2.4.0
    default:    php82-ldap: 8.2.27
    default:    php82-mbstring: 8.2.27
    default:    php82-pcntl: 8.2.27
    default:    php82-pdo: 8.2.27
    default:    php82-pear: 1.10.13
    default:    php82-pear-Crypt_CHAP: 1.5.0_1
    default:    php82-pecl-mcrypt: 1.0.7
    default:    php82-pecl-radius: 1.4.0b1_2
    default:    php82-phalcon: 5.8.0
    default:    php82-phpseclib: 3.0.42
    default:    php82-session: 8.2.27
    default:    php82-simplexml: 8.2.27
    default:    php82-sockets: 8.2.27
    default:    php82-sqlite3: 8.2.27
    default:    php82-xml: 8.2.27
    default:    php82-zlib: 8.2.27
    default:    pkcs11-helper: 1.29.0_3
    default:    py311-Babel: 2.16.0
    default:    py311-Jinja2: 3.1.4
    default:    py311-aioquic: 1.2.0
    default:    py311-anyio: 4.7.0
    default:    py311-async_generator: 1.10
    default:    py311-attrs: 24.3.0
    default:    py311-bottleneck: 1.3.8_1
    default:    py311-certifi: 2024.12.14
    default:    py311-cffi: 1.17.1
    default:    py311-charset-normalizer: 3.4.1_1
    default:    py311-cryptography: 42.0.8_5,1
    default:    py311-dnspython: 2.7.0,1
    default:    py311-duckdb: 1.1.3
    default:    py311-h11: 0.14.0
    default:    py311-h2: 4.1.0
    default:    py311-hpack: 4.0.0
    default:    py311-httpcore: 1.0.7
    default:    py311-httpx: 0.28.1
    default:    py311-hyperframe: 6.0.0
    default:    py311-idna: 3.10
    default:    py311-ldap3: 2.9.1
    default:    py311-markupsafe: 2.1.5_1
    default:    py311-netaddr: 1.3.0
    default:    py311-numexpr: 2.10.2
    default:    py311-numpy: 1.26.4_2,1
    default:    py311-openssl: 24.1.0,1
    default:    py311-outcome: 1.3.0_1
    default:    py311-packaging: 24.2
    default:    py311-pandas: 2.1.4,1
    default:    py311-pyasn1: 0.6.0
    default:    py311-pyasn1-modules: 0.4.0
    default:    py311-pycparser: 2.22
    default:    py311-pylsqpack: 0.3.18
    default:    py311-pysocks: 1.7.1_1
    default:    py311-python-dateutil: 2.9.0
    default:    py311-pytz: 2024.2,1
    default:    py311-pyyaml: 6.0.1
    default:    py311-requests: 2.32.3
    default:    py311-service-identity: 24.2.0
    default:    py311-setuptools: 63.1.0_1
    default:    py311-six: 1.17.0
    default:    py311-sniffio: 1.3.1
    default:    py311-socksio: 1.0.0_1
    default:    py311-sortedcontainers: 2.4.0
    default:    py311-sqlite3: 3.11.11_7
    default:    py311-trio: 0.28.0
    default:    py311-truststore: 0.10.0
    default:    py311-typing-extensions: 4.12.2
    default:    py311-tzdata: 2024.2
    default:    py311-ujson: 5.10.0
    default:    py311-urllib3: 1.26.20,1
    default:    py311-vici: 5.9.11
    default:    python311: 3.11.11
    default:    radvd: 2.19_4
    default:    readline: 8.2.13_2
    default:    rrdtool: 1.9.0
    default:    samplicator: 1.3.8.r1_1
    default:    sqlite3: 3.46.1,1
    default:    strongswan: 5.9.14
    default:    sudo: 1.9.16p2_1
    default:    suricata: 7.0.8
    default:    syslog-ng: 4.8.1_3
    default:    unbound: 1.22.0_1
    default:    wpa_supplicant: 2.11_2
    default:    zip: 3.0_4
    default:    zstd: 1.5.6
    default:
    default: Number of packages to be installed: 171
    default:
    default: The process will require 1 GiB more space.
    default: 175 MiB to be downloaded.
    default: [1/171] Fetching py311-sqlite3-3.11.11_7.pkg: ..... done
    default: [2/171] Fetching py311-anyio-4.7.0.pkg: .......... done
    default: [3/171] Fetching unbound-1.22.0_1.pkg: .......... done
    default: [4/171] Fetching php82-session-8.2.27.pkg: ..... done
    default: [5/171] Fetching wpa_supplicant-2.11_2.pkg: .......... done
    default: [6/171] Fetching mpdecimal-4.0.0.pkg: .......... done
    default: [7/171] Fetching flock-2.37.2_1.pkg: ... done
    default: [8/171] Fetching filterlog-0.7_1.pkg: . done
    default: [9/171] Fetching dpinger-3.3.pkg: .. done
    default: [10/171] Fetching py311-cryptography-42.0.8_5,1.pkg: .......... done
    default: [11/171] Fetching lighttpd-1.4.76_1.pkg: .......... done
    default: [12/171] Fetching php82-pear-Crypt_CHAP-1.5.0_1.pkg: . done
    default: [13/171] Fetching libidn2-2.3.7.pkg: .......... done
    default: [14/171] Fetching py311-service-identity-24.2.0.pkg: ... done
    default: [15/171] Fetching opnsense-update-24.7.12.pkg: ..... done
    default: [16/171] Fetching hostapd-2.11_1.pkg: .......... done
    default: [17/171] Fetching py311-pandas-2.1.4,1.pkg: .......... done
    default: [18/171] Fetching py311-sniffio-1.3.1.pkg: .. done
    default: [19/171] Fetching py311-bottleneck-1.3.8_1.pkg: .......... done
    default: [20/171] Fetching flowd-0.9.1_5.pkg: .......... done
    default: [21/171] Fetching py311-httpcore-1.0.7.pkg: .......... done
    default: [22/171] Fetching py311-hyperframe-6.0.0.pkg: ... done
    default: [23/171] Fetching openssl-3.0.15_1,1.pkg: .......... done
    default: [24/171] Fetching py311-pycparser-2.22.pkg: .......... done
    default: [25/171] Fetching boost-libs-1.86.0_1.pkg: .......... done
    default: [26/171] Fetching monit-5.34.3.pkg: .......... done
    default: [27/171] Fetching py311-numpy-1.26.4_2,1.pkg: .......... done
    default: [28/171] Fetching libyaml-0.2.5.pkg: ......... done
    default: [29/171] Fetching py311-python-dateutil-2.9.0.pkg: .......... done
    default: [30/171] Fetching nettle-3.10.1.pkg: .......... done
    default: [31/171] Fetching lzo2-2.10_1.pkg: .......... done
    default: [32/171] Fetching py311-six-1.17.0.pkg: .... done
    default: [33/171] Fetching nss-3.107.pkg: .......... done
    default: [34/171] Fetching dhcrelay-1.0.pkg: .... done
    default: [35/171] Fetching libunistring-1.2.pkg: .......... done
    default: [36/171] Fetching cpdup-1.22_1.pkg: .... done
    default: [37/171] Fetching php82-zlib-8.2.27.pkg: ... done
    default: [38/171] Fetching php82-dom-8.2.27.pkg: ......... done
    default: [39/171] Fetching py311-charset-normalizer-3.4.1_1.pkg: .......... done
    default: [40/171] Fetching php82-simplexml-8.2.27.pkg: ... done
    default: [41/171] Fetching py311-pyasn1-modules-0.4.0.pkg: .......... done
    default: [42/171] Fetching libiconv-1.17_1.pkg: .......... done
    default: [43/171] Fetching json-c-0.18.pkg: ......... done
    default: [44/171] Fetching easy-rsa-3.2.1_1,1.pkg: ....... done
    default: [45/171] Fetching libcbor-0.11.0.pkg: ..... done
    default: [46/171] Fetching py311-pyyaml-6.0.1.pkg: .......... done
    default: [47/171] Fetching choparp-20150613_1.pkg: . done
    default: [48/171] Fetching ldns-1.8.4.pkg: .......... done
    default: [49/171] Fetching py311-aioquic-1.2.0.pkg: .......... done
    default: [50/171] Fetching e2fsprogs-libuuid-1.47.2.pkg: ..... done
    default: [51/171] Fetching py311-setuptools-63.1.0_1.pkg: .......... done
    default: [52/171] Fetching py311-idna-3.10.pkg: .......... done
    default: [53/171] Fetching cyrus-sasl-gssapi-2.1.28.pkg: .... done
    default: [54/171] Fetching openvpn-2.6.13.pkg: .......... done
    default: [55/171] Fetching cpustats-0.1.pkg: . done
    default: [56/171] Fetching php82-pdo-8.2.27.pkg: ....... done
    default: [57/171] Fetching libnghttp2-1.64.0.pkg: .......... done
    default: [58/171] Fetching libxml2-2.11.9.pkg: .......... done
    default: [59/171] Fetching krb5-1.21.3.pkg: .......... done
    default: [60/171] Fetching php82-curl-8.2.27.pkg: ...... done
    default: [61/171] Fetching py311-cffi-1.17.1.pkg: .......... done
    default: [62/171] Fetching icu-74.2_1,1.pkg: .......... done
    default: [63/171] Fetching php82-pecl-radius-1.4.0b1_2.pkg: ... done
    default: [64/171] Fetching py311-httpx-0.28.1.pkg: .......... done
    default: [65/171] Fetching dnsmasq-2.90_4,1.pkg: .......... done
    default: [66/171] Fetching py311-packaging-24.2.pkg: .......... done
    default: [67/171] Fetching py311-netaddr-1.3.0.pkg: .......... done
    default: [68/171] Fetching libmcrypt-2.5.8_4.pkg: .......... done
    default: [69/171] Fetching rrdtool-1.9.0.pkg: .......... done
    default: [70/171] Fetching dhcp6c-20241008.pkg: ......... done
    default: [71/171] Fetching libargon2-20190702_1.pkg: ........ done
    default: [72/171] Fetching php82-phalcon-5.8.0.pkg: .......... done
    default: [73/171] Fetching php82-mbstring-8.2.27.pkg: .......... done
    default: [74/171] Fetching radvd-2.19_4.pkg: ....... done
    default: [75/171] Fetching isc-dhcp44-server-4.4.3P1_2.pkg: .......... done
    default: [76/171] Fetching py311-pytz-2024.2,1.pkg: .......... done
    default: [77/171] Fetching py311-pysocks-1.7.1_1.pkg: .... done
    default: [78/171] Fetching ntp-4.2.8p18_1.pkg: .......... done
    default: [79/171] Fetching syslog-ng-4.8.1_3.pkg: .......... done
    default: [80/171] Fetching py311-markupsafe-2.1.5_1.pkg: ... done
    default: [81/171] Fetching libpsl-0.21.5_1.pkg: ........ done
    default: [82/171] Fetching py311-requests-2.32.3.pkg: .......... done
    default: [83/171] Fetching py311-attrs-24.3.0.pkg: .......... done
    default: [84/171] Fetching libfido2-1.15.0.pkg: .......... done
    default: [85/171] Fetching php82-ldap-8.2.27.pkg: ..... done
    default: [86/171] Fetching py311-sortedcontainers-2.4.0.pkg: ...... done
    default: [87/171] Fetching ca_root_nss-3.104.pkg: .......... done
    default: [88/171] Fetching libevent-2.1.12.pkg: .......... done
    default: [89/171] Fetching python311-3.11.11.pkg: .......... done
    default: [90/171] Fetching py311-vici-5.9.11.pkg: ... done
    default: [91/171] Fetching py311-trio-0.28.0.pkg: .......... done
    default: [92/171] Fetching py311-async_generator-1.10.pkg: ...... done
    default: [93/171] Fetching libcjson-1.7.18_2.pkg: ..... done
    default: [94/171] Fetching py311-dnspython-2.7.0,1.pkg: .......... done
    default: [95/171] Fetching ivykis-0.43.2.pkg: ......... done
    default: [96/171] Fetching py311-ldap3-2.9.1.pkg: .......... done
    default: [97/171] Fetching py311-certifi-2024.12.14.pkg: .......... done
    default: [98/171] Fetching kea-2.6.1_2.pkg: .......... done
    default: [99/171] Fetching beep-1.0_2.pkg: . done
    default: [100/171] Fetching libedit-3.1.20240808,1.pkg: .......... done
    default: [101/171] Fetching py311-hpack-4.0.0.pkg: ....... done
    default: [102/171] Fetching liblz4-1.10.0,1.pkg: .......... done
    default: [103/171] Fetching py311-h2-4.1.0.pkg: .......... done
    default: [104/171] Fetching py311-tzdata-2024.2.pkg: .......... done
    default: [105/171] Fetching pkcs11-helper-1.29.0_3.pkg: .......... done
    default: [106/171] Fetching php82-google-api-php-client-2.4.0.pkg: .......... done
    default: [107/171] Fetching iftop-1.0.p4_1.pkg: ..... done
    default: [108/171] Fetching ifinfo-13.0_1.pkg: . done
    default: [109/171] Fetching php82-sockets-8.2.27.pkg: ...... done
    default: [110/171] Fetching php82-8.2.27.pkg: .......... done
    default: [111/171] Fetching py311-Babel-2.16.0.pkg: .......... done
    default: [112/171] Fetching php82-sqlite3-8.2.27.pkg: .... done
    default: [113/171] Fetching zstd-1.5.6.pkg: .......... done
    default: [114/171] Fetching samplicator-1.3.8.r1_1.pkg: ... done
    default: [115/171] Fetching log4cplus-2.1.2.pkg: .......... done
    default: [116/171] Fetching py311-outcome-1.3.0_1.pkg: .. done
    default: [117/171] Fetching pcre2-10.43.pkg: .......... done
    default: [118/171] Fetching php82-pcntl-8.2.27.pkg: ... done
    default: [119/171] Fetching php82-xml-8.2.27.pkg: ... done
    default: [120/171] Fetching brotli-1.1.0,1.pkg: .......... done
    default: [121/171] Fetching curl-8.11.1_1.pkg: .......... done
    default: [122/171] Fetching gmp-6.3.0.pkg: .......... done
    default: [123/171] Fetching nspr-4.36.pkg: .......... done
    default: [124/171] Fetching expiretable-0.6_3.pkg: . done
    default: [125/171] Fetching gettext-runtime-0.23.1.pkg: .......... done
    default: [126/171] Fetching jansson-2.14.pkg: ...... done
    default: [127/171] Fetching py311-numexpr-2.10.2.pkg: .......... done
    default: [128/171] Fetching py311-socksio-1.0.0_1.pkg: ... done
    default: [129/171] Fetching hyperscan-5.4.2.pkg: .......... done
    default: [130/171] Fetching libpfctl-0.15.pkg: .. done
    default: [131/171] Fetching py311-truststore-0.10.0.pkg: ..... done
    default: [132/171] Fetching py311-urllib3-1.26.20,1.pkg: .......... done
    default: [133/171] Fetching indexinfo-0.3.1.pkg: . done
    default: [134/171] Fetching openssh-portable-9.9.p1_1,1.pkg: .......... done
    default: [135/171] Fetching php82-phpseclib-3.0.42.pkg: .......... done
    default: [136/171] Fetching cyrus-sasl-2.1.28_5.pkg: .......... done
    default: [137/171] Fetching libnet-1.3,1.pkg: .......... done
    default: [138/171] Fetching libltdl-2.5.4.pkg: ..... done
    default: [139/171] Fetching suricata-7.0.8.pkg: .......... done
    default: [140/171] Fetching zip-3.0_4.pkg: .......... done
    default: [141/171] Fetching mpd5-5.9_18.pkg: .......... done
    default: [142/171] Fetching sqlite3-3.46.1,1.pkg: .......... done
    default: [143/171] Fetching php82-gettext-8.2.27.pkg: . done
    default: [144/171] Fetching py311-pylsqpack-0.3.18.pkg: ........ done
    default: [145/171] Fetching openldap26-client-2.6.9.pkg: .......... done
    default: [146/171] Fetching glib-2.80.5_1,2.pkg: .......... done
    default: [147/171] Fetching php82-pecl-mcrypt-1.0.7.pkg: .. done
    default: [148/171] Fetching py311-pyasn1-0.6.0.pkg: .......... done
    default: [149/171] Fetching libucl-0.9.2.pkg: .......... done
    default: [150/171] Fetching libsodium-1.0.19.pkg: .......... done
    default: [151/171] Fetching py311-ujson-5.10.0.pkg: ...... done
    default: [152/171] Fetching perl5-5.36.3_2.pkg: .......... done
    default: [153/171] Fetching opnsense-24.7.12_4.pkg: .......... done
    default: [154/171] Fetching oniguruma-6.9.10.pkg: .......... done
    default: [155/171] Fetching py311-duckdb-1.1.3.pkg: .......... done
    default: [156/171] Fetching py311-typing-extensions-4.12.2.pkg: ......... done
    default: [157/171] Fetching libffi-3.4.6.pkg: ...... done
    default: [158/171] Fetching readline-8.2.13_2.pkg: .......... done
    default: [159/171] Fetching sudo-1.9.16p2_1.pkg: .......... done
    default: [160/171] Fetching php82-ctype-8.2.27.pkg: . done
    default: [161/171] Fetching strongswan-5.9.14.pkg: .......... done
    default: [162/171] Fetching opnsense-installer-24.7.pkg: ... done
    default: [163/171] Fetching opnsense-lang-24.7.8.pkg: .......... done
    default: [164/171] Fetching pftop-0.10_1.pkg: ........ done
    default: [165/171] Fetching php82-pear-1.10.13.pkg: .......... done
    default: [166/171] Fetching pam_opnsense-24.1.pkg: . done
    default: [167/171] Fetching expat-2.6.4.pkg: .......... done
    default: [168/171] Fetching py311-openssl-24.1.0,1.pkg: .......... done
    default: [169/171] Fetching php82-filter-8.2.27.pkg: ... done
    default: [170/171] Fetching py311-Jinja2-3.1.4.pkg: .......... done
    default: [171/171] Fetching py311-h11-0.14.0.pkg: .......... done
    default: Checking integrity... done (0 conflicting)
    default: [1/171] Installing indexinfo-0.3.1...
    default: [1/171] Extracting indexinfo-0.3.1: .... done
    default: [2/171] Installing mpdecimal-4.0.0...
    default: [2/171] Extracting mpdecimal-4.0.0: .......... done
    default: [3/171] Installing openssl-3.0.15_1,1...
    default: [3/171] Extracting openssl-3.0.15_1,1: .......... done
    default: [4/171] Installing libffi-3.4.6...
    default: [4/171] Extracting libffi-3.4.6: .......... done
    default: [5/171] Installing readline-8.2.13_2...
    default: [5/171] Extracting readline-8.2.13_2: .......... done
    default: [6/171] Installing python311-3.11.11...
    default: [6/171] Extracting python311-3.11.11: .......... done
    default: [7/171] Installing py311-pycparser-2.22...
    default: [7/171] Extracting py311-pycparser-2.22: .......... done
    default: [8/171] Installing py311-setuptools-63.1.0_1...
    default: [8/171] Extracting py311-setuptools-63.1.0_1: .......... done
    default: [9/171] Installing py311-sniffio-1.3.1...
    default: [9/171] Extracting py311-sniffio-1.3.1: .......... done
    default: [10/171] Installing py311-hyperframe-6.0.0...
    default: [10/171] Extracting py311-hyperframe-6.0.0: .......... done
    default: [11/171] Installing libunistring-1.2...
    default: [11/171] Extracting libunistring-1.2: .......... done
    default: [12/171] Installing py311-idna-3.10...
    default: [12/171] Extracting py311-idna-3.10: .......... done
    default: [13/171] Installing libxml2-2.11.9...
    default: [13/171] Extracting libxml2-2.11.9: .......... done
    default: [14/171] Installing py311-cffi-1.17.1...
    default: [14/171] Extracting py311-cffi-1.17.1: .......... done
    default: [15/171] Installing libargon2-20190702_1...
    default: [15/171] Extracting libargon2-20190702_1: .......... done
    default: [16/171] Installing libedit-3.1.20240808,1...
    default: [16/171] Extracting libedit-3.1.20240808,1: .......... done
    default: [17/171] Installing py311-hpack-4.0.0...
    default: [17/171] Extracting py311-hpack-4.0.0: .......... done
    default: [18/171] Installing pcre2-10.43...
    default: [18/171] Extracting pcre2-10.43: .......... done
    default: [19/171] Installing gettext-runtime-0.23.1...
    default: [19/171] Extracting gettext-runtime-0.23.1: .......... done
    default: [20/171] Installing py311-truststore-0.10.0...
    default: [20/171] Extracting py311-truststore-0.10.0: .......... done
    default: [21/171] Installing py311-pyasn1-0.6.0...
    default: [21/171] Extracting py311-pyasn1-0.6.0: .......... done
    default: [22/171] Installing py311-typing-extensions-4.12.2...
    default: [22/171] Extracting py311-typing-extensions-4.12.2: .......... done
    default: [23/171] Installing py311-anyio-4.7.0...
    default: [23/171] Extracting py311-anyio-4.7.0: .......... done
    default: [24/171] Installing py311-cryptography-42.0.8_5,1...
    default: [24/171] Extracting py311-cryptography-42.0.8_5,1: .......... done
    default: [25/171] Installing libidn2-2.3.7...
    default: [25/171] Extracting libidn2-2.3.7: .......... done
    default: [26/171] Installing py311-numpy-1.26.4_2,1...
    default: [26/171] Extracting py311-numpy-1.26.4_2,1: .......... done
    default: [27/171] Installing py311-six-1.17.0...
    default: [27/171] Extracting py311-six-1.17.0: .......... done
    default: [28/171] Installing py311-pyasn1-modules-0.4.0...
    default: [28/171] Extracting py311-pyasn1-modules-0.4.0: .......... done
    default: [29/171] Installing krb5-1.21.3...
    default: [29/171] Extracting krb5-1.21.3: .......... done
    default: [30/171] Installing py311-attrs-24.3.0...
    default: [30/171] Extracting py311-attrs-24.3.0: .......... done
    default: [31/171] Installing libcjson-1.7.18_2...
    default: [31/171] Extracting libcjson-1.7.18_2: .......... done
    default: [32/171] Installing py311-certifi-2024.12.14...
    default: [32/171] Extracting py311-certifi-2024.12.14: .......... done
    default: [33/171] Installing liblz4-1.10.0,1...
    default: [33/171] Extracting liblz4-1.10.0,1: .......... done
    default: [34/171] Installing py311-h2-4.1.0...
    default: [34/171] Extracting py311-h2-4.1.0: .......... done
    default: [35/171] Installing php82-8.2.27...
    default: [35/171] Extracting php82-8.2.27: .......... done
    default: [36/171] Installing cyrus-sasl-2.1.28_5...
    default: *** Added group `cyrus' (id 60)
    default: *** Added user `cyrus' (id 60)
    default: [36/171] Extracting cyrus-sasl-2.1.28_5: .......... done
    default: [37/171] Installing sqlite3-3.46.1,1...
    default: [37/171] Extracting sqlite3-3.46.1,1: .......... done
    default: [38/171] Installing py311-h11-0.14.0...
    default: [38/171] Extracting py311-h11-0.14.0: .......... done
    default: [39/171] Installing py311-sqlite3-3.11.11_7...
    default: [39/171] Extracting py311-sqlite3-3.11.11_7: ........ done
    default: [40/171] Installing py311-service-identity-24.2.0...
    default: [40/171] Extracting py311-service-identity-24.2.0: .......... done
    default: [41/171] Installing py311-bottleneck-1.3.8_1...
    default: [41/171] Extracting py311-bottleneck-1.3.8_1: .......... done
    default: [42/171] Installing py311-httpcore-1.0.7...
    default: [42/171] Extracting py311-httpcore-1.0.7: .......... done
    default: [43/171] Installing libyaml-0.2.5...
    default: [43/171] Extracting libyaml-0.2.5: ......... done
    default: [44/171] Installing py311-python-dateutil-2.9.0...
    default: [44/171] Extracting py311-python-dateutil-2.9.0: .......... done
    default: [45/171] Installing php82-zlib-8.2.27...
    default: [45/171] Extracting php82-zlib-8.2.27: ........ done
    default: [46/171] Installing libiconv-1.17_1...
    default: [46/171] Extracting libiconv-1.17_1: .......... done
    default: [47/171] Installing libcbor-0.11.0...
    default: [47/171] Extracting libcbor-0.11.0: .......... done
    default: [48/171] Installing cyrus-sasl-gssapi-2.1.28...
    default: [48/171] Extracting cyrus-sasl-gssapi-2.1.28: .......... done
    default: [49/171] Installing libnghttp2-1.64.0...
    default: [49/171] Extracting libnghttp2-1.64.0: .......... done
    default: [50/171] Installing icu-74.2_1,1...
    default: [50/171] Extracting icu-74.2_1,1: .......... done
    default: [51/171] Installing py311-packaging-24.2...
    default: [51/171] Extracting py311-packaging-24.2: .......... done
    default: [52/171] Installing libmcrypt-2.5.8_4...
    default: [52/171] Extracting libmcrypt-2.5.8_4: .......... done
    default: [53/171] Installing py311-pytz-2024.2,1...
    default: [53/171] Extracting py311-pytz-2024.2,1: .......... done
    default: [54/171] Installing py311-pysocks-1.7.1_1...
    default: [54/171] Extracting py311-pysocks-1.7.1_1: .......... done
    default: [55/171] Installing libpsl-0.21.5_1...
    default: [55/171] Extracting libpsl-0.21.5_1: .......... done
    default: [56/171] Installing py311-sortedcontainers-2.4.0...
    default: [56/171] Extracting py311-sortedcontainers-2.4.0: .......... done
    default: [57/171] Installing py311-async_generator-1.10...
    default: [57/171] Extracting py311-async_generator-1.10: .......... done
    default: [58/171] Installing py311-tzdata-2024.2...
    default: [58/171] Extracting py311-tzdata-2024.2: .......... done
    default: [59/171] Installing zstd-1.5.6...
    default: [59/171] Extracting zstd-1.5.6: .......... done
    default: [60/171] Installing py311-outcome-1.3.0_1...
    default: [60/171] Extracting py311-outcome-1.3.0_1: .......... done
    default: [61/171] Installing php82-xml-8.2.27...
    default: [61/171] Extracting php82-xml-8.2.27: ......... done
    default: [62/171] Installing brotli-1.1.0,1...
    default: [62/171] Extracting brotli-1.1.0,1: .......... done
    default: [63/171] Installing gmp-6.3.0...
    default: [63/171] Extracting gmp-6.3.0: .......... done
    default: [64/171] Installing nspr-4.36...
    default: [64/171] Extracting nspr-4.36: .......... done
    default: [65/171] Installing py311-numexpr-2.10.2...
    default: [65/171] Extracting py311-numexpr-2.10.2: .......... done
    default: [66/171] Installing py311-socksio-1.0.0_1...
    default: [66/171] Extracting py311-socksio-1.0.0_1: .......... done
    default: [67/171] Installing libltdl-2.5.4...
    default: [67/171] Extracting libltdl-2.5.4: .......... done
    default: [68/171] Installing py311-pylsqpack-0.3.18...
    default: [68/171] Extracting py311-pylsqpack-0.3.18: .......... done
    default: [69/171] Installing oniguruma-6.9.10...
    default: [69/171] Extracting oniguruma-6.9.10: .......... done
    default: [70/171] Installing py311-openssl-24.1.0,1...
    default: [70/171] Extracting py311-openssl-24.1.0,1: .......... done
    default: [71/171] Installing php82-session-8.2.27...
    default: [71/171] Extracting php82-session-8.2.27: .......... done
    default: [72/171] Installing py311-pandas-2.1.4,1...
    default: [72/171] Extracting py311-pandas-2.1.4,1: .......... done
    default: [73/171] Installing boost-libs-1.86.0_1...
    default: [73/171] Extracting boost-libs-1.86.0_1: .......... done
    default: [74/171] Installing nettle-3.10.1...
    default: [74/171] Extracting nettle-3.10.1: .......... done
    default: [75/171] Installing lzo2-2.10_1...
    default: [75/171] Extracting lzo2-2.10_1: .......... done
    default: [76/171] Installing nss-3.107...
    default: [76/171] Extracting nss-3.107: .......... done
    default: [77/171] Installing cpdup-1.22_1...
    default: [77/171] Extracting cpdup-1.22_1: ..... done
    default: [78/171] Installing py311-charset-normalizer-3.4.1_1...
    default: [78/171] Extracting py311-charset-normalizer-3.4.1_1: .......... done
    default: [79/171] Installing json-c-0.18...
    default: [79/171] Extracting json-c-0.18: .......... done
    default: [80/171] Installing easy-rsa-3.2.1_1,1...
    default: [80/171] Extracting easy-rsa-3.2.1_1,1: .......... done
    default: [81/171] Installing py311-pyyaml-6.0.1...
    default: [81/171] Extracting py311-pyyaml-6.0.1: .......... done
    default: [82/171] Installing ldns-1.8.4...
    default: [82/171] Extracting ldns-1.8.4: .......... done
    default: [83/171] Installing py311-aioquic-1.2.0...
    default: [83/171] Extracting py311-aioquic-1.2.0: .......... done
    default: [84/171] Installing e2fsprogs-libuuid-1.47.2...
    default: [84/171] Extracting e2fsprogs-libuuid-1.47.2: .......... done
    default: [85/171] Installing php82-pdo-8.2.27...
    default: [85/171] Extracting php82-pdo-8.2.27: .......... done
    default: [86/171] Installing py311-httpx-0.28.1...
    default: [86/171] Extracting py311-httpx-0.28.1: .......... done
    default: [87/171] Installing php82-mbstring-8.2.27...
    default: [87/171] Extracting php82-mbstring-8.2.27: .......... done
    default: [88/171] Installing py311-markupsafe-2.1.5_1...
    default: [88/171] Extracting py311-markupsafe-2.1.5_1: .......... done
    default: [89/171] Installing libfido2-1.15.0...
    default: [89/171] Extracting libfido2-1.15.0: .......... done
    default: [90/171] Installing libevent-2.1.12...
    default: [90/171] Extracting libevent-2.1.12: .......... done
    default: [91/171] Installing py311-trio-0.28.0...
    default: [91/171] Extracting py311-trio-0.28.0: .......... done
    default: [92/171] Installing ivykis-0.43.2...
    default: [92/171] Extracting ivykis-0.43.2: .......... done
    default: [93/171] Installing pkcs11-helper-1.29.0_3...
    default: [93/171] Extracting pkcs11-helper-1.29.0_3: .......... done
    default: [94/171] Installing py311-Babel-2.16.0...
    default: [94/171] Extracting py311-Babel-2.16.0: .......... done
    default: [95/171] Installing log4cplus-2.1.2...
    default: [95/171] Extracting log4cplus-2.1.2: .......... done
    default: [96/171] Installing curl-8.11.1_1...
    default: [96/171] Extracting curl-8.11.1_1: .......... done
    default: [97/171] Installing jansson-2.14...
    default: [97/171] Extracting jansson-2.14: .......... done
    default: [98/171] Installing hyperscan-5.4.2...
    default: [98/171] Extracting hyperscan-5.4.2: .......... done
    default: [99/171] Installing libpfctl-0.15...
    default: [99/171] Extracting libpfctl-0.15: ...... done
    default: [100/171] Installing py311-urllib3-1.26.20,1...
    default: [100/171] Extracting py311-urllib3-1.26.20,1: .......... done
    default: [101/171] Installing libnet-1.3,1...
    default: [101/171] Extracting libnet-1.3,1: .......... done
    default: [102/171] Installing openldap26-client-2.6.9...
    default: [102/171] Extracting openldap26-client-2.6.9: .......... done
    default: [103/171] Installing glib-2.80.5_1,2...
    default: [103/171] Extracting glib-2.80.5_1,2: .......... done
    default: [104/171] Installing php82-pecl-mcrypt-1.0.7...
    default: [104/171] Extracting php82-pecl-mcrypt-1.0.7: ........ done
    default: [105/171] Installing libucl-0.9.2...
    default: [105/171] Extracting libucl-0.9.2: .......... done
    default: [106/171] Installing libsodium-1.0.19...
    default: [106/171] Extracting libsodium-1.0.19: .......... done
    default: [107/171] Installing perl5-5.36.3_2...
    default: [107/171] Extracting perl5-5.36.3_2: .......... done
    default: [108/171] Installing php82-pear-1.10.13...
    default: [108/171] Extracting php82-pear-1.10.13: .......... done
    default: [109/171] Installing expat-2.6.4...
    default: [109/171] Extracting expat-2.6.4: .......... done
    default: [110/171] Installing unbound-1.22.0_1...
    default: ===> Creating groups
    default: Using existing group 'unbound'
    default: ===> Creating users
    default: Using existing user 'unbound'
    default: [110/171] Extracting unbound-1.22.0_1: .......... done
    default: [111/171] Installing wpa_supplicant-2.11_2...
    default: [111/171] Extracting wpa_supplicant-2.11_2: ....... done
    default: [112/171] Installing flock-2.37.2_1...
    default: [112/171] Extracting flock-2.37.2_1: ...... done
    default: [113/171] Installing filterlog-0.7_1...
    default: [113/171] Extracting filterlog-0.7_1: .... done
    default: [114/171] Installing dpinger-3.3...
    default: [114/171] Extracting dpinger-3.3: .... done
    default: [115/171] Installing lighttpd-1.4.76_1...
    default: ===> Creating groups
    default: Using existing group 'www'
    default: ===> Creating users
    default: Using existing user 'www'
    default: [115/171] Extracting lighttpd-1.4.76_1: .......... done
    default: [116/171] Installing php82-pear-Crypt_CHAP-1.5.0_1...
    default: [116/171] Extracting php82-pear-Crypt_CHAP-1.5.0_1: ...... done
    default: install ok: channel://pear.php.net/Crypt_CHAP-1.5.0
    default: [117/171] Installing opnsense-update-24.7.12...
    default: [117/171] Extracting opnsense-update-24.7.12: .......... done
    default: [118/171] Installing hostapd-2.11_1...
    default: [118/171] Extracting hostapd-2.11_1: ....... done
    default: [119/171] Installing flowd-0.9.1_5...
    default: ===> Creating groups
    default: Creating group '_flowd' with gid '542'
    default: ===> Creating users
    default: Creating user '_flowd' with uid '542'
    default: [119/171] Extracting flowd-0.9.1_5: .......... done
    default: [120/171] Installing monit-5.34.3...
    default: [120/171] Extracting monit-5.34.3: ....... done
    default: [121/171] Installing dhcrelay-1.0...
    default: [121/171] Extracting dhcrelay-1.0: ....... done
    default: [122/171] Installing php82-dom-8.2.27...
    default: [122/171] Extracting php82-dom-8.2.27: .......... done
    default: [123/171] Installing php82-simplexml-8.2.27...
    default: [123/171] Extracting php82-simplexml-8.2.27: ......... done
    default: [124/171] Installing choparp-20150613_1...
    default: [124/171] Extracting choparp-20150613_1: ...... done
    default: [125/171] Installing openvpn-2.6.13...
    default: ===> Creating groups
    default: Creating group 'openvpn' with gid '301'
    default: ===> Creating users
    default: Creating user 'openvpn' with uid '301'
    default: [125/171] Extracting openvpn-2.6.13: .......... done
    default: [126/171] Installing cpustats-0.1...
    default: [126/171] Extracting cpustats-0.1: . done
    default: [127/171] Installing php82-curl-8.2.27...
    default: [127/171] Extracting php82-curl-8.2.27: .......... done
    default: [128/171] Installing php82-pecl-radius-1.4.0b1_2...
    default: [128/171] Extracting php82-pecl-radius-1.4.0b1_2: .......... done
    default: [129/171] Installing dnsmasq-2.90_4,1...
    default: [129/171] Extracting dnsmasq-2.90_4,1: .......... done
    default: [130/171] Installing py311-netaddr-1.3.0...
    default: [130/171] Extracting py311-netaddr-1.3.0: .......... done
    default: [131/171] Installing rrdtool-1.9.0...
    default: [131/171] Extracting rrdtool-1.9.0: .......... done
    default: [132/171] Installing dhcp6c-20241008...
    default: [132/171] Extracting dhcp6c-20241008: ........ done
    default: [133/171] Installing php82-phalcon-5.8.0...
    default: [133/171] Extracting php82-phalcon-5.8.0: ........ done
    default: [134/171] Installing radvd-2.19_4...
    default: [134/171] Extracting radvd-2.19_4: .......... done
    default: [135/171] Installing isc-dhcp44-server-4.4.3P1_2...
    default: ===> Creating groups
    default: Creating group 'dhcpd' with gid '136'
    default: ===> Creating users
    default: Creating user 'dhcpd' with uid '136'
    default: [135/171] Extracting isc-dhcp44-server-4.4.3P1_2: .......... done
    default: [136/171] Installing ntp-4.2.8p18_1...
    default: [136/171] Extracting ntp-4.2.8p18_1: .......... done
    default: [137/171] Installing syslog-ng-4.8.1_3...
    default: [137/171] Extracting syslog-ng-4.8.1_3: .......... done
    default: [138/171] Installing py311-requests-2.32.3...
    default: [138/171] Extracting py311-requests-2.32.3: .......... done
    default: [139/171] Installing php82-ldap-8.2.27...
    default: [139/171] Extracting php82-ldap-8.2.27: ........ done
    default: [140/171] Installing ca_root_nss-3.104...
    default: [140/171] Extracting ca_root_nss-3.104: ..... done
    default: [141/171] Installing py311-vici-5.9.11...
    default: [141/171] Extracting py311-vici-5.9.11: .......... done
    default: [142/171] Installing py311-dnspython-2.7.0,1...
    default: [142/171] Extracting py311-dnspython-2.7.0,1: .......... done
    default: [143/171] Installing py311-ldap3-2.9.1...
    default: [143/171] Extracting py311-ldap3-2.9.1: .......... done
    default: [144/171] Installing kea-2.6.1_2...
    default: [144/171] Extracting kea-2.6.1_2: .......... done
    default: [145/171] Installing beep-1.0_2...
    default: [145/171] Extracting beep-1.0_2: ..... done
    default: [146/171] Installing php82-google-api-php-client-2.4.0...
    default: [146/171] Extracting php82-google-api-php-client-2.4.0: .......... done
    default: [147/171] Installing iftop-1.0.p4_1...
    default: [147/171] Extracting iftop-1.0.p4_1: ..... done
    default: [148/171] Installing ifinfo-13.0_1...
    default: [148/171] Extracting ifinfo-13.0_1: .... done
    default: [149/171] Installing php82-sockets-8.2.27...
    default: [149/171] Extracting php82-sockets-8.2.27: .......... done
    default: [150/171] Installing php82-sqlite3-8.2.27...
    default: [150/171] Extracting php82-sqlite3-8.2.27: ......... done
    default: [151/171] Installing samplicator-1.3.8.r1_1...
    default: [151/171] Extracting samplicator-1.3.8.r1_1: ..... done
    default: [152/171] Installing php82-pcntl-8.2.27...
    default: [152/171] Extracting php82-pcntl-8.2.27: ......... done
    default: [153/171] Installing expiretable-0.6_3...
    default: [153/171] Extracting expiretable-0.6_3: ... done
    default: [154/171] Installing openssh-portable-9.9.p1_1,1...
    default: [154/171] Extracting openssh-portable-9.9.p1_1,1: .......... done
    default: [155/171] Installing php82-phpseclib-3.0.42...
    default: [155/171] Extracting php82-phpseclib-3.0.42: ......... done
    default: [156/171] Installing suricata-7.0.8...
    default: [156/171] Extracting suricata-7.0.8: .......... done
    default: [157/171] Installing zip-3.0_4...
    default: [157/171] Extracting zip-3.0_4: .......... done
    default: [158/171] Installing mpd5-5.9_18...
    default: [158/171] Extracting mpd5-5.9_18: .......... done
    default: [159/171] Installing php82-gettext-8.2.27...
    default: [159/171] Extracting php82-gettext-8.2.27: ........ done
    default: [160/171] Installing py311-ujson-5.10.0...
    default: [160/171] Extracting py311-ujson-5.10.0: ......... done
    default: [161/171] Installing py311-duckdb-1.1.3...
    default: [161/171] Extracting py311-duckdb-1.1.3: .......... done
    default: [162/171] Installing sudo-1.9.16p2_1...
    default: [162/171] Extracting sudo-1.9.16p2_1: .......... done
    default: [163/171] Installing php82-ctype-8.2.27...
    default: [163/171] Extracting php82-ctype-8.2.27: ........ done
    default: [164/171] Installing strongswan-5.9.14...
    default: [164/171] Extracting strongswan-5.9.14: .......... done
    default: [165/171] Installing opnsense-installer-24.7...
    default: [165/171] Extracting opnsense-installer-24.7: .......... done
    default: [166/171] Installing opnsense-lang-24.7.8...
    default: [166/171] Extracting opnsense-lang-24.7.8: .......... done
    default: [167/171] Installing pftop-0.10_1...
    default: [167/171] Extracting pftop-0.10_1: ..... done
    default: [168/171] Installing pam_opnsense-24.1...
    default: [168/171] Extracting pam_opnsense-24.1: ........ done
    default: [169/171] Installing php82-filter-8.2.27...
    default: [169/171] Extracting php82-filter-8.2.27: ......... done
    default: [170/171] Installing py311-Jinja2-3.1.4...
    default: [170/171] Extracting py311-Jinja2-3.1.4: .......... done
    default: [171/171] Installing opnsense-24.7.12_4...
    default: [171/171] Extracting opnsense-24.7.12_4: .......... done
    default: Updating /etc/shells
    default: Registering root shell
    default: Hooking into /etc/rc
    default: Hooking into /etc/rc.shutdown
    default: Starting configd.
    default: >>> Invoking update script 'refresh.sh'
    default: Generating GIO modules cache
    default: Compiling glib schemas
    default: No schema files found: doing nothing.
    default: =====
    default: Message from python311-3.11.11:
    default:
    default: --
    default: Note that some standard Python modules are provided as separate ports
    default: as they require additional dependencies. They are available as:
    default:
    default: py311-gdbm       databases/py-gdbm@py311
    default: py311-sqlite3    databases/py-sqlite3@py311
    default: py311-tkinter    x11-toolkits/py-tkinter@py311
    default: =====
    default: Message from cyrus-sasl-2.1.28_5:
    default:
    default: --
    default: You can use sasldb2 for authentication, to add users use:
    default:
    default:    saslpasswd2 -c username
    default:
    default: If you want to enable SMTP AUTH with the system Sendmail, read
    default: Sendmail.README
    default:
    default: NOTE: This port has been compiled with a default pwcheck_method of
    default:       auxprop.  If you want to authenticate your user by /etc/passwd,
    default:       PAM or LDAP, install ports/security/cyrus-sasl2-saslauthd and
    default:       set sasl_pwcheck_method to saslauthd after installing the
    default:       Cyrus-IMAPd 2.X port.  You should also check the
    default:       /usr/local/lib/sasl2/*.conf files for the correct
    default:       pwcheck_method.
    default:       If you want to use GSSAPI mechanism, install
    default:       ports/security/cyrus-sasl2-gssapi.
    default:       If you want to use SRP mechanism, install
    default:       ports/security/cyrus-sasl2-srp.
    default:       If you want to use LDAP auxprop plugin, install
    default:       ports/security/cyrus-sasl2-ldapdb.
    default: =====
    default: Message from php82-zlib-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-zlib.ini.sample
    default: =====
    default: Message from php82-xml-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-xml.ini.sample
    default: =====
    default: Message from php82-session-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-18-session.ini.sample
    default: =====
    default: Message from py311-pandas-2.1.4,1:
    default:
    default: --
    default: Install math/py-statsmodels to enable parts of pandas.stats.
    default: Install devel/py-xarray to enable the to_xarray() function.
    default: =====
    default: Message from boost-libs-1.86.0_1:
    default:
    default: --
    default: You have built the Boost library with thread support.
    default:
    default: Don't forget to add -pthread to your linker options when
    default: linking your code.
    default: =====
    default: Message from easy-rsa-3.2.1_1,1:
    default:
    default: --
    default: NOTE: easyrsa will require you to initialize a PKI upon first use.
    default:
    default: ONLY for the very first run for a new PKI, do something such as this,
    default: assuming you will have its data in $HOME/my_new_pki:
    default:
    default:   easyrsa --pki-dir=$HOME/my_new_pki init-pki # DANGEROUS - DESTROYS ~/my_new_pki
    default:
    default: See /usr/local/share/doc/easy-rsa/README.quickstart.md for further information.
    default:
    default: An on-line help is available, you can run:
    default:
    default:   easyrsa help          # for help on commands
    default:   easyrsa help options  # for help on options
    default: =====
    default: Message from php82-pdo-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-pdo.ini.sample
    default: =====
    default: Message from php82-mbstring-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-mbstring.ini.sample
    default: =====
    default: Message from py311-urllib3-1.26.20,1:
    default:
    default: --
    default: Since version 1.25 HTTPS connections are now verified by default which is done
    default: via "cert_reqs = 'CERT_REQUIRED'".  While certificate verification can be
    default: disabled via "cert_reqs = 'CERT_NONE'", it's highly recommended to leave it on.
    default:
    default: Various consumers of net/py-urllib3 already have implemented routines that
    default: either explicitly enable or disable HTTPS certificate verification (e.g. via
    default: configuration settings, CLI arguments, etc.).
    default:
    default: Yet it may happen that there are still some consumers which don't explicitly
    default: enable/disable certificate verification for HTTPS connections which could then
    default: lead to errors (as is often the case with self-signed certificates).
    default:
    default: In case of an error one should try first to temporarily disable certificate
    default: verification of the problematic urllib3 consumer to see if that approach will
    default: remedy the issue.
    default: =====
    default: Message from openldap26-client-2.6.9:
    default:
    default: --
    default: The OpenLDAP client package has been successfully installed.
    default:
    default: Edit
    default:   /usr/local/etc/openldap/ldap.conf
    default: to change the system-wide client defaults.
    default:
    default: Try `man ldap.conf' and visit the OpenLDAP FAQ-O-Matic at
    default:   http://www.OpenLDAP.org/faq/index.cgi?file=3
    default: for more information.
    default: =====
    default: Message from php82-pecl-mcrypt-1.0.7:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-mcrypt.ini.sample
    default: =====
    default: Message from wpa_supplicant-2.11_2:
    default:
    default: --
    default: To use the ports version of WPA Supplicant instead of the base, add:
    default:
    default:     wpa_supplicant_program="/usr/local/sbin/wpa_supplicant"
    default:
    default: to /etc/rc.conf
    default: =====
    default: Message from hostapd-2.11_1:
    default:
    default: --
    default: Add the following to /etc/rc.conf to use the ports version instead
    default: of the base version:
    default:
    default:     hostapd_program="/usr/local/sbin/hostapd"
    default: =====
    default: Message from monit-5.34.3:
    default:
    default: --
    default: USAGE:
    default:
    default: To enable monit you need to add monit_enable="YES" to rc.conf file.
    default: Before running monit you have to configure monitrc file. There is
    default: example configuration file monitrc.sample.
    default:
    default: /usr/local/etc/monitrc.sample
    default: =====
    default: Message from php82-dom-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-dom.ini.sample
    default: =====
    default: Message from php82-simplexml-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-simplexml.ini.sample
    default: =====
    default: Message from openvpn-2.6.13:
    default:
    default: --
    default: Edit /etc/rc.conf[.local] to start OpenVPN automatically at system
    default: startup. See /usr/local/etc/rc.d/openvpn for details.
    default:
    default: Connect to VPN server as a client with this command to include
    default: the client.up/down scripts in the initialization:
    default: openvpn-client <spec>.ovpn
    default:
    default: For compatibility notes when interoperating with older OpenVPN
    default: versions, please see <http://openvpn.net/relnotes.html>
    default:
    default: Note that OpenVPN does not officially support LibreSSL.
    default:
    default: Note that OpenVPN configures a separate user and group "openvpn",
    default: which should be used instead of the NFS user "nobody"
    default: when an unprivileged user account is desired.
    default:
    default: You may want to add user openvpn and group openvpn when creating your
    default: configuration files, the example configuration shows this only as comments.
    default: =====
    default: Message from php82-curl-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-curl.ini.sample
    default: =====
    default: Message from php82-pecl-radius-1.4.0b1_2:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-radius.ini.sample
    default: =====
    default: Message from dnsmasq-2.90_4,1:
    default:
    default: --
    default: To enable dnsmasq, edit /usr/local/etc/dnsmasq.conf and
    default: set dnsmasq_enable="YES" in /etc/rc.conf[.local]
    default:
    default: Further options and actions are documented inside
    default: /usr/local/etc/rc.d/dnsmasq
    default:
    default: SECURITY RECOMMENDATION
    default: ~~~~~~~~~~~~~~~~~~~~~~~
    default: It is recommended to enable the wpad-related options
    default: at the end of the configuration file (you may need to
    default: copy them from the example file to yours) to fix
    default: CERT Vulnerability VU#598349.
    default: =====
    default: Message from php82-phalcon-5.8.0:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-30-phalcon.ini.sample
    default: =====
    default: Message from isc-dhcp44-server-4.4.3P1_2:
    default:
    default: --
    default: ****  To setup dhcpd, please edit /usr/local/etc/dhcpd.conf.
    default:
    default: ****  This port installs the dhcp daemon, but doesn't invoke dhcpd by default.
    default:       If you want to invoke dhcpd at startup, add these lines to /etc/rc.conf:
    default:
    default:        dhcpd_enable="YES"                          # dhcpd enabled?
    default:        dhcpd_flags="-q"                            # command option(s)
    default:        dhcpd_conf="/usr/local/etc/dhcpd.conf"      # configuration file
    default:        dhcpd_ifaces=""                             # ethernet interface(s)
    default:        dhcpd_withumask="022"                       # file creation mask
    default:
    default: ****  If compiled with paranoia support (the default), the following rc.conf
    default:       options are also supported:
    default:
    default:        dhcpd_chuser_enable="YES"           # runs w/o privileges?
    default:        dhcpd_withuser="dhcpd"              # user name to run as
    default:        dhcpd_withgroup="dhcpd"             # group name to run as
    default:        dhcpd_chroot_enable="YES"           # runs chrooted?
    default:        dhcpd_devfs_enable="YES"            # use devfs if available?
    default:        dhcpd_rootdir="/var/db/dhcpd"       # directory to run in
    default:        dhcpd_includedir="<some_dir>"       # directory with config-
    default:                                              files to include
    default:
    default: ****  WARNING: never edit the chrooted or jailed dhcpd.conf file but
    default:       /usr/local/etc/dhcpd.conf instead which is always copied where
    default:       needed upon startup.
    default: =====
    default: Message from ntp-4.2.8p18_1:
    default:
    default: --
    default: Please add
    default:
    default:    ntpd_program="/usr/local/sbin/ntpd"
    default:    ntpdate_program="/usr/local/sbin/ntpdate"
    default:
    default: to your /etc/rc.conf or run
    default:
    default:    sysrc ntpd_program="/usr/local/sbin/ntpd"
    default:    sysrc ntpdate_program="/usr/local/sbin/ntpdate"
    default:
    default: to enable ntp from ports/packages instead of base ntp.
    default: =====
    default: Message from syslog-ng-4.8.1_3:
    default:
    default: --
    default: syslog-ng is now installed!  To replace FreeBSD's standard syslogd
    default: (/usr/sbin/syslogd), complete these steps:
    default:
    default: 1. Create a configuration file named /usr/local/etc/syslog-ng.conf
    default:    (a sample named syslog-ng.conf.sample has been included in
    default:    /usr/local/etc). Note that this is a change in 2.0.2
    default:    version, previous ones put the config file in
    default:    /usr/local/etc/syslog-ng/syslog-ng.conf, so if this is an update
    default:    move that file in the right place
    default:
    default: 2. Configure syslog-ng to start automatically by adding the following
    default:    to /etc/rc.conf:
    default:
    default:         syslog_ng_enable="YES"
    default:
    default: 3. Prevent the standard FreeBSD syslogd from starting automatically by
    default:    adding a line to the end of your /etc/rc.conf file that reads:
    default:
    default:         syslogd_enable="NO"
    default:
    default: 4. Shut down the standard FreeBSD syslogd:
    default:
    default:      kill `cat /var/run/syslog.pid`
    default:
    default: 5. Start syslog-ng:
    default:
    default:      /usr/local/etc/rc.d/syslog-ng start
    default: =====
    default: Message from php82-ldap-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-ldap.ini.sample
    default: =====
    default: Message from ca_root_nss-3.104:
    default:
    default: --
    default: FreeBSD does not, and can not warrant that the certification authorities
    default: whose certificates are included in this package have in any way been
    default: audited for trustworthiness or RFC 3647 compliance.
    default:
    default: Assessment and verification of trust is the complete responsibility of
    default: the system administrator.
    default:
    default: This package installs symlinks to support root certificate discovery
    default: for software that either uses other cryptographic libraries than
    default: OpenSSL, or use OpenSSL but do not follow recommended practice.
    default:
    default: If you prefer to do this manually, replace the following symlinks with
    default: either an empty file or your site-local certificate bundle.
    default:
    default:   * /etc/ssl/cert.pem
    default:   * /usr/local/etc/ssl/cert.pem
    default:   * /usr/local/openssl/cert.pem
    default: =====
    default: Message from beep-1.0_2:
    default:
    default: --
    default: Speaker sound support:
    default: ======================
    default:
    default: For PC speaker sound to work you need to be in the operator group
    default: and need r/w permissions to /dev/speaker device.
    default:
    default: Load kernel module:
    default:
    default: # kldload speaker
    default:
    default: Add a user to operator group:
    default:
    default: % pw groupmod operator -m jerry
    default:
    default: Uncomment the following lines in /etc/devfs.rules file (create it
    default: if it doesn't exist):
    default:
    default: # Allow members of group operator to cat things to the speaker
    default:
    default: [speaker=10]
    default: add path 'speaker' mode 0660 group operator
    default:
    default: To load these new rules add the following to /etc/rc.conf:
    default:
    default: devfs_speaker_ruleset="speaker"
    default:
    default: Then restart devfs to load the new rules:
    default:
    default: % /etc/rc.d/devfs restart
    default: =====
    default: Message from php82-sockets-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-sockets.ini.sample
    default: =====
    default: Message from php82-sqlite3-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-sqlite3.ini.sample
    default: =====
    default: Message from php82-pcntl-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-pcntl.ini.sample
    default: =====
    default: Message from openssh-portable-9.9.p1_1,1:
    default:
    default: --
    default: To enable this port, add openssh_enable="YES" in your rc.conf. To
    default: prevent conflict with openssh in the base system add sshd_enable="NO"
    default: in your rc.conf. Also you can configure openssh at another TCP port (via
    default: sshd_config 'Port' and 'Listen' options or via 'openssh_flags'
    default: variable in rc.conf) and run it in same time with base sshd.
    default:
    default: 'PermitRootLogin no' is the default for the OpenSSH port.
    default: This now matches the PermitRootLogin configuration of OpenSSH in
    default: the base system.  Please be aware of this when upgrading your
    default: OpenSSH port, and if truly necessary, re-enable remote root login
    default: by readjusting this option in your sshd_config.
    default:
    default: Users are encouraged to create single-purpose users with ssh keys, disable
    default: Password authentication by setting 'PasswordAuthentication no' and
    default: 'ChallengeResponseAuthentication no', and to define very narrow sudo
    default: privileges instead of using root for automated tasks.
    default: =====
    default: Message from suricata-7.0.8:
    default:
    default: --
    default: If you want to run Suricata in IDS mode, add to /etc/rc.conf:
    default:
    default:    suricata_enable="YES"
    default:    suricata_interface="<if>"
    default:
    default: NOTE: Declaring suricata_interface is MANDATORY for Suricata in IDS Mode.
    default:
    default: However, if you want to run Suricata in Inline IPS Mode in divert(4) mode,
    default: add to /etc/rc.conf:
    default:
    default:    suricata_enable="YES"
    default:    suricata_divertport="8000"
    default:
    default: NOTE:
    default:    Suricata won't start in IDS mode without an interface configured.
    default:    Therefore if you omit suricata_interface from rc.conf, FreeBSD's
    default:    rc.d/suricata will automatically try to start Suricata in IPS Mode
    default:    (on divert port 8000, by default).
    default:
    default: Alternatively, if you want to run Suricata in Inline IPS Mode in high-speed
    default: netmap(4) mode, add to /etc/rc.conf:
    default:
    default:    suricata_enable="YES"
    default:    suricata_netmap="YES"
    default:
    default: NOTE:
    default:    Suricata requires additional interface settings in the configuration
    default:    file to run in netmap(4) mode.
    default:
    default: RULES: Suricata IDS/IPS Engine comes without rules by default. You should
    default: add rules by yourself and set an updating strategy. To do so, please visit:
    default:
    default:  http://www.openinfosecfoundation.org/documentation/rules.html
    default:  http://www.openinfosecfoundation.org/documentation/emerging-threats.html
    default:
    default: You may want to try BPF in zerocopy mode to test performance improvements:
    default:
    default:    sysctl -w net.bpf.zerocopy_enable=1
    default:
    default: Don't forget to add net.bpf.zerocopy_enable=1 to /etc/sysctl.conf
    default: =====
    default: Message from php82-gettext-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-gettext.ini.sample
    default: =====
    default: Message from php82-ctype-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-ctype.ini.sample
    default: =====
    default: Message from strongswan-5.9.14:
    default:
    default: --
    default: The default strongSwan configuration interface have been updated to vici since version 5.9.2_1.
    default: To use the stroke interface by default either compile the port without the vici option or
    default: set 'strongswan_interface="stroke"' in your rc.conf file.
    default: =====
    default: Message from php82-filter-8.2.27:
    default:
    default: --
    default: This file has been added to automatically load the installed extension:
    default: /usr/local/etc/php/ext-20-filter.ini.sample
    default: =====
    default: Message from opnsense-24.7.12_4:
    default:
    default: --
    default: Rising up, back on the street...
    default: Fetching base-24.7.12-amd64.txz: .......................................................................................................................... done
    default: Fetching kernel-24.7.12-amd64.txz: ................................ done
    default: !!!!!!!!!!!! ATTENTION !!!!!!!!!!!!!!!
    default: ! A critical upgrade is in progress. !
    default: ! Please do not turn off the system. !
    default: !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
    default: Installing kernel-24.7.12-amd64.txz... done
    default: Installing base-24.7.12-amd64.txz... done
    default: Cleaning obsolete files... done
    default: Please reboot.
    default: #####################################################
    default: #                                                   #
    default: #  OPNsense provisioning finished - shutting down.  #
    default: #  Use `vagrant up` to start your OPNsense.         #
    default: #                                                   #
    default: #####################################################
    default: shutdown: [pid 7631]
    default: Shutdown NOW!
    default: Shutdown NOW!
    default:
    default: System shutdown time has arrived
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session9\vagrant-opnsense> vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: You assigned a static IP ending in ".1" or ":1" to this machine.
==> default: This is very often used by the router and can cause the
==> default: network to not work properly. If the network doesn't work
==> default: properly, try changing this IP.
==> default: You assigned a static IP ending in ".1" or ":1" to this machine.
==> default: This is very often used by the router and can cause the
==> default: network to not work properly. If the network doesn't work
==> default: properly, try changing this IP.
==> default: Checking if box 'punktde/freebsd-141-ufs' version '14.1.4' is up to date...
==> default: Clearing any previously set forwarded ports...
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
    default: Adapter 2: hostonly
    default: Adapter 3: intnet
==> default: Forwarding ports...
    default: 1194 (guest) => 1194 (host) (adapter 1)
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Running 'pre-boot' VM customizations...
==> default: Booting VM...
==> default: Waiting for machine to boot. This may take a few minutes...
    default: SSH address: 127.0.0.1:2222
    default: SSH username: vagrant
    default: SSH auth method: private key
==> default: Machine booted and ready!
==> default: Checking for guest additions in VM...
    default: No guest additions were detected on the base box for this VM! Guest
    default: additions are required for forwarded ports, shared folders, host only
    default: networking, and more. If SSH fails on this machine, please install
    default: the guest additions and repackage the box to continue.
    default:
    default: This is not an error message; everything may continue to work properly,
    default: in which case you may ignore this message.
==> default: Configuring and enabling network interfaces...
==> default: Machine already provisioned. Run `vagrant provision` or use the `--provision`
==> default: flag to force provisioning. Provisioners marked to run always will still run.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session9\vagrant-opnsense> vagrant halt
==> default: Attempting graceful shutdown of VM...
```
