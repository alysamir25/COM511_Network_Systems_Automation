Windows PowerShell 5.1
Copyright (C) Microsoft Corporation. All rights reserved.

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\FreeIPA_lab> vagrant up ipa
Bringing machine 'ipa' up with 'virtualbox' provider...
==> ipa: Importing base box 'boxomatic/rocky-9'...
==> ipa: Matching MAC address for NAT networking...
==> ipa: Checking if box 'boxomatic/rocky-9' version '20260917.0.1' is up to date...
==> ipa: Setting the name of the VM: FreeIPA_lab_ipa_1796984629450_73594
==> ipa: Fixed port collision for 22 => 2222. Now on port 2201.
==> ipa: Clearing any previously set network interfaces...
==> ipa: Preparing network interfaces based on configuration...
    ipa: Adapter 1: nat
    ipa: Adapter 2: hostonly
==> ipa: Forwarding ports...
    ipa: 22 (guest) => 2201 (host) (adapter 1)
==> ipa: Running 'pre-boot' VM customizations...
==> ipa: Booting VM...
==> ipa: Waiting for machine to boot. This may take a few minutes...
    ipa: SSH address: 127.0.0.1:2201
    ipa: SSH username: vagrant
    ipa: SSH auth method: private key
    ipa: Warning: Connection timeout. Retrying...
    ipa:
    ipa: Vagrant insecure key detected. Vagrant will automatically replace
    ipa: this with a newly generated keypair for better security.
    ipa:
    ipa: Inserting generated public key within guest...
    ipa: Removing insecure key from the guest if it's present...
    ipa: Key inserted! Disconnecting and reconnecting using new SSH key...
==> ipa: Machine booted and ready!
==> ipa: Checking for guest additions in VM...
==> ipa: Setting hostname...
==> ipa: Configuring and enabling network interfaces...
==> ipa: Running provisioner: Install and configure FreeIPA server (shell)...
    ipa: Running: script: Install and configure FreeIPA server
    ipa: ============================================================
    ipa: Starting FreeIPA PoC server provisioning
    ipa: Hostname: ipa.poc.test
    ipa: Domain:   poc.test
    ipa: Realm:    POC.TEST
    ipa: Address:  192.168.56.10
    ipa: ============================================================
    ipa: Configured hostname and /etc/hosts.
    ipa: Installing FreeIPA and supporting packages...
    ipa: Extra Packages for Enterprise Linux 9 - x86_64  5.2 MB/s |  20 MB   00:03
    ipa: Extra Packages for Enterprise Linux 9 openh264  1.7 kB/s | 2.5 kB   00:01
    ipa: Rocky Linux 9 - BaseOS                          4.0 MB/s |  11 MB   00:02
    ipa: Rocky Linux 9 - AppStream                       3.8 MB/s |  16 MB   00:04
    ipa: Rocky Linux 9 - Extras                           10 kB/s |  18 kB   00:01
    ipa: Package firewalld-1.3.4-20.el9_8.noarch is already installed.
    ipa: Package curl-7.76.1-40.el9_8.5.x86_64 is already installed.
    ipa: Dependencies resolved.
    ipa: ==================================================================================================
    ipa:  Package                                   Arch    Version               Repo        Size
    ipa: ==================================================================================================
    ipa: Installing:
    ipa:  bind-utils                                x86_64  32:9.16.50-12.el9_9.1          appstream  206 k
    ipa:  chrony                                    x86_64  4.8-1.el9               baseos     347 k
    ipa:  ipa-server                                x86_64  4.13.4-1.el9_9.2               appstream  415 k
    ipa:  ipa-server-dns                            noarch  4.13.4-1.el9_9.2               appstream   55 k
    ipa: Upgrading:
    ipa:  audit                                     x86_64  3.1.5-9.el9               baseos     253 k
    ipa:  audit-libs                                x86_64  3.1.5-9.el9               baseos     121 k
    ipa:  curl                                      x86_64  7.76.1-44.el9_9.1              baseos     294 k
    ipa:  dbus-libs                                 x86_64  1:1.12.20-10.el9               baseos     151 k
    ipa:  krb5-libs                                 x86_64  1.21.1-10.el9_9.2              baseos     759 k
    ipa:  libcurl                                   x86_64  7.76.1-44.el9_9.1              baseos     286 k
    ipa:  libldb                                    x86_64  4.24.5-2.el9               baseos     181 k
    ipa:  libsss_certmap                            x86_64  2.9.9-3.el9               baseos      87 k
    ipa:  libsss_idmap                              x86_64  2.9.9-3.el9               baseos      38 k
    ipa:  libsss_nss_idmap                          x86_64  2.9.9-3.el9               baseos      42 k
    ipa:  libsss_sudo                               x86_64  2.9.9-3.el9               baseos      32 k
    ipa:  libtalloc                                 x86_64  2.4.4-1.el9               baseos      33 k
    ipa:  libtdb                                    x86_64  1.4.15-1.el9               baseos      53 k
    ipa:  openldap                                  x86_64  2.6.13-1.el9               baseos     266 k
    ipa:  openssl                                   x86_64  1:3.5.10-1.el9_9               baseos     1.4 M
    ipa:  openssl-devel                             x86_64  1:3.5.10-1.el9_9               appstream  3.5 M
    ipa:  openssl-fips-provider                     x86_64  1:3.5.10-1.el9_9               baseos     817 k
    ipa:  openssl-libs                              x86_64  1:3.5.10-1.el9_9               baseos     2.3 M
    ipa:  policycoreutils                           x86_64  3.6-9.el9               baseos     205 k
    ipa:  selinux-policy                            noarch  38.1.86-1.el9               baseos      41 k
    ipa:  selinux-policy-targeted                   noarch  38.1.86-1.el9               baseos     6.6 M
    ipa:  sssd-client                               x86_64  2.9.9-3.el9               baseos     152 k
    ipa:  sssd-common                               x86_64  2.9.9-3.el9               baseos     1.6 M
    ipa:  sssd-kcm                                  x86_64  2.9.9-3.el9               baseos     106 k
    ipa: Installing dependencies:
    ipa:  389-ds-base                               x86_64  2.9.0-6.el9_9               appstream  2.9 M
    ipa:  389-ds-base-libs                          x86_64  2.9.0-6.el9_9               appstream  1.5 M
    ipa:  adobe-source-code-pro-fonts               noarch  2.030.1.050-12.el9.1           baseos     831 k
    ipa:  adwaita-cursor-theme                      noarch  40.1.1-3.el9               appstream  623 k
    ipa:  adwaita-icon-theme                        noarch  40.1.1-3.el9               appstream   11 M
    ipa:  alsa-lib                                  x86_64  1.2.16.1-1.el9               appstream  529 k
    ipa:  apache-commons-cli                        noarch  1.4-20.el9               appstream   69 k
    ipa:  apache-commons-codec                      noarch  1.15-10.el9               appstream  300 k
    ipa:  apache-commons-io                         noarch  1:2.8.0-12.el9               appstream  282 k
    ipa:  apache-commons-lang3                      noarch  3.12.0-10.el9               appstream  557 k
    ipa:  apache-commons-logging                    noarch  1.2-33.el9               appstream   75 k
    ipa:  apache-commons-net                        noarch  3.6-17.el9               appstream  288 k
    ipa:  apr                                       x86_64  1.7.0-12.el9_3               appstream  122 k
    ipa:  apr-util                                  x86_64  1.6.1-23.el9_8.1               appstream   94 k
    ipa:  apr-util-bdb                              x86_64  1.6.1-23.el9_8.1               appstream   12 k
    ipa:  at-spi2-atk                               x86_64  2.38.0-4.el9               appstream   86 k
    ipa:  at-spi2-core                              x86_64  2.40.3-1.el9               appstream  176 k
    ipa:  atk                                       x86_64  2.36.0-5.el9               appstream  270 k
    ipa:  augeas-libs                               x86_64  1.14.1-3.el9               appstream  373 k
    ipa:  autofs                                    x86_64  1:5.1.7-68.el9               baseos     365 k
    ipa:  bind                                      x86_64  32:9.16.50-12.el9_9.1          appstream  500 k
    ipa:  bind-dnssec-doc                           noarch  32:9.16.50-12.el9_9.1          appstream   47 k
    ipa:  bind-dnssec-utils                         x86_64  32:9.16.50-12.el9_9.1          appstream  115 k
    ipa:  bind-dyndb-ldap                           x86_64  11.11-4.el9               appstream  104 k
    ipa:  bind-libs                                 x86_64  32:9.16.50-12.el9_9.1          appstream  1.3 M
    ipa:  bind-license                              noarch  32:9.16.50-12.el9_9.1          appstream   15 k
    ipa:  bluez-libs                                x86_64  5.87+1.git30db66dc971b-1.el9_8 baseos      82 k
    ipa:  cairo                                     x86_64  1.17.4-7.el9               appstream  659 k
    ipa:  cairo-gobject                             x86_64  1.17.4-7.el9               appstream   18 k
    ipa:  certmonger                                x86_64  0.79.21-1.el9               appstream  601 k
    ipa:  checkpolicy                               x86_64  3.6-1.el9               appstream  352 k
    ipa:  colord-libs                               x86_64  1.4.5-6.el9_6               appstream  228 k
    ipa:  copy-jdk-configs                          noarch  4.0-3.el9.0.1               appstream   27 k
    ipa:  cups-libs                                 x86_64  1:2.3.3op2-42.el9_9            baseos     261 k
    ipa:  cyrus-sasl-gssapi                         x86_64  2.1.27-22.el9_7               baseos      24 k
    ipa:  cyrus-sasl-md5                            x86_64  2.1.27-22.el9_7               appstream   40 k
    ipa:  cyrus-sasl-plain                          x86_64  2.1.27-22.el9_7               baseos      21 k
    ipa:  dbus-tools                                x86_64  1:1.12.20-10.el9               baseos      50 k
    ipa:  ecj                                       noarch  1:4.20-17.el9               appstream  1.9 M
    ipa:  fdk-aac-free                              x86_64  2.0.0-8.el9               appstream  324 k
    ipa:  fftw-libs-single                          x86_64  3.3.8-14.el9               appstream  935 k
    ipa:  flac-libs                                 x86_64  1.3.3-10.el9_2.1               appstream  217 k
    ipa:  fontawesome-fonts                         noarch  1:4.7.0-13.el9               appstream  204 k
    ipa:  fontconfig                                x86_64  2.14.0-2.el9_1               appstream  274 k
    ipa:  freetype                                  x86_64  2.10.4-10.el9_5               baseos     386 k
    ipa:  fribidi                                   x86_64  1.0.10-6.el9.2               appstream   84 k
    ipa:  fstrm                                     x86_64  0.6.1-3.el9               appstream   27 k
    ipa:  gdk-pixbuf2                               x86_64  2.42.6-6.el9_7.1               appstream  465 k
    ipa:  gdk-pixbuf2-modules                       x86_64  2.42.6-6.el9_7.1               appstream   84 k
    ipa:  glib-networking                           x86_64  2.68.3-3.el9_9.1               baseos     167 k
    ipa:  graphite2                                 x86_64  1.3.14-9.el9               baseos      94 k
    ipa:  gsettings-desktop-schemas                 x86_64  40.0-8.el9_7               baseos     665 k
    ipa:  gsm                                       x86_64  1.0.19-6.el9               appstream   33 k
    ipa:  gssproxy                                  x86_64  0.8.4-7.el9               baseos     108 k
    ipa:  gstreamer1                                x86_64  1.22.12-3.el9_9.1              appstream  1.4 M
    ipa:  gtk-update-icon-cache                     x86_64  3.24.31-11.el9               appstream   32 k
    ipa:  harfbuzz                                  x86_64  2.7.4-10.el9               baseos     623 k
    ipa:  hicolor-icon-theme                        noarch  0.17-13.el9               appstream   66 k
    ipa:  httpcomponents-client                     noarch  4.5.13-7.el9               appstream  655 k
    ipa:  httpcomponents-core                       noarch  4.4.13-11.el9               appstream  630 k
    ipa:  httpd                                     x86_64  2.4.62-13.el9_8.9              appstream   47 k
    ipa:  httpd-core                                x86_64  2.4.62-13.el9_8.9              appstream  1.4 M
    ipa:  httpd-filesystem                          noarch  2.4.62-13.el9_8.9              appstream   14 k
    ipa:  httpd-tools                               x86_64  2.4.62-13.el9_8.9              appstream   81 k
    ipa:  idm-jss                                   x86_64  5.7.0-1.el9               appstream  1.4 M
    ipa:  idm-jss-tomcat                            x86_64  5.7.0-1.el9               appstream   39 k
    ipa:  idm-ldapjdk                               noarch  5.6.0-1.el9               appstream  468 k
    ipa:  idm-pki-acme                              noarch  11.7.1-2.el9_8               appstream  183 k
    ipa:  idm-pki-base                              noarch  11.7.1-2.el9_8               appstream  258 k
    ipa:  idm-pki-ca                                noarch  11.7.1-2.el9_8               appstream  2.0 M
    ipa:  idm-pki-java                              noarch  11.7.1-2.el9_8               appstream  733 k
    ipa:  idm-pki-kra                               noarch  11.7.1-2.el9_8               appstream  392 k
    ipa:  idm-pki-server                            noarch  11.7.1-2.el9_8               appstream  3.4 M
    ipa:  idm-pki-tools                             x86_64  11.7.1-2.el9_8               appstream  916 k
    ipa:  ipa-client                                x86_64  4.13.4-1.el9_9.2               appstream  135 k
    ipa:  ipa-client-common                         noarch  4.13.4-1.el9_9.2               appstream   46 k
    ipa:  ipa-common                                noarch  4.13.4-1.el9_9.2               appstream  816 k
    ipa:  ipa-healthcheck-core                      noarch  0.19-1.el9               appstream   57 k
    ipa:  ipa-selinux                               noarch  4.13.4-1.el9_9.2               appstream   41 k
    ipa:  ipa-server-common                         noarch  4.13.4-1.el9_9.2               appstream  2.9 M
    ipa:  jakarta-activation                        noarch  1.2.2-8.el9               appstream   77 k
    ipa:  jakarta-annotations                       noarch  1.3.5-16.el9               appstream   44 k
    ipa:  java-17-openjdk                           x86_64  1:17.0.21.1.2-2.2.el9          appstream  428 k
    ipa:  java-17-openjdk-devel                     x86_64  1:17.0.21.1.2-2.2.el9          appstream  4.7 M
    ipa:  java-17-openjdk-headless                  x86_64  1:17.0.21.1.2-2.2.el9          appstream   44 M
    ipa:  javapackages-filesystem                   noarch  6.4.0-1.el9               appstream   10 k
    ipa:  javapackages-tools                        noarch  6.4.0-1.el9               appstream   31 k
    ipa:  jaxb-api                                  noarch  2.3.3-5.el9.0.1               appstream  108 k
    ipa:  jbigkit-libs                              x86_64  2.1-23.el9               appstream   52 k
    ipa:  jboss-jaxrs-2.0-api                       noarch  1.0.0-16.el9.0.1               appstream  111 k
    ipa:  jboss-logging                             noarch  3.4.1-9.el9.0.1               appstream   57 k
    ipa:  jboss-logging-tools                       noarch  2.2.1-7.el9               appstream  220 k
    ipa:  jdeparser                                 noarch  2.0.3-12.el9               appstream  216 k
    ipa:  json-glib                                 x86_64  1.6.6-1.el9_9.1               baseos     151 k
    ipa:  krb5-pkinit                               x86_64  1.21.1-10.el9_9.2              baseos      61 k
    ipa:  krb5-server                               x86_64  1.21.1-10.el9_9.2              baseos     296 k
    ipa:  krb5-workstation                          x86_64  1.21.1-10.el9_9.2              baseos     498 k
    ipa:  lcms2                                     x86_64  2.12-3.el9               appstream  166 k
    ipa:  ldns                                      x86_64  1.7.1-13.el9               appstream  161 k
    ipa:  libXcomposite                             x86_64  0.4.5-7.el9               appstream   23 k
    ipa:  libXcursor                                x86_64  1.2.0-7.el9               appstream   30 k
    ipa:  libXdamage                                x86_64  1.1.5-7.el9               appstream   22 k
    ipa:  libXfixes                                 x86_64  5.0.3-16.el9               appstream   19 k
    ipa:  libXft                                    x86_64  2.3.3-8.el9               appstream   61 k
    ipa:  libXi                                     x86_64  1.7.10-8.el9_8.3               appstream   39 k
    ipa:  libXinerama                               x86_64  1.1.4-10.el9               appstream   14 k
    ipa:  libXrandr                                 x86_64  1.5.2-8.el9               appstream   27 k
    ipa:  libXrender                                x86_64  0.9.10-17.el9_9.1              appstream   26 k
    ipa:  libXtst                                   x86_64  1.2.3-16.el9_8.1               appstream   20 k
    ipa:  libasyncns                                x86_64  0.8-22.el9               appstream   29 k
    ipa:  libcanberra                               x86_64  0.30-27.el9               appstream   85 k
    ipa:  libdb-utils                               x86_64  5.3.28-57.el9_6               appstream  137 k
    ipa:  libepoxy                                  x86_64  1.5.5-4.el9               appstream  244 k
    ipa:  libev                                     x86_64  4.33-6.el9               baseos      51 k
    ipa:  libfontenc                                x86_64  1.1.3-17.el9_9.1               appstream   29 k
    ipa:  libgusb                                   x86_64  0.3.8-2.el9               baseos      50 k
    ipa:  libicu                                    x86_64  67.1-10.el9_6               baseos     9.6 M
    ipa:  libipa_hbac                               x86_64  2.9.9-3.el9               baseos      32 k
    ipa:  libjose                                   x86_64  14-1.el9               appstream   63 k
    ipa:  libjpeg-turbo                             x86_64  2.0.90-7.el9               appstream  174 k
    ipa:  libkadm5                                  x86_64  1.21.1-10.el9_9.2              baseos      78 k
    ipa:  libldac                                   x86_64  2.0.2.3-10.el9               appstream   40 k
    ipa:  libmaxminddb                              x86_64  1.5.2-4.el9               appstream   32 k
    ipa:  libnfsidmap                               x86_64  1:2.5.4-45.el9               baseos      60 k
    ipa:  libnsl2                                   x86_64  2.0.0-1.el9.0.1               appstream   30 k
    ipa:  libogg                                    x86_64  2:1.3.4-6.el9               appstream   32 k
    ipa:  libpng                                    x86_64  2:1.6.37-17.el9               baseos     116 k
    ipa:  libproxy                                  x86_64  0.4.15-35.el9               baseos      73 k
    ipa:  libsbc                                    x86_64  1.4-10.el9               appstream   43 k
    ipa:  libsndfile                                x86_64  1.0.31-10.el9               appstream  205 k
    ipa:  libsoup                                   x86_64  2.72.0-17.el9_9.6              appstream  391 k
    ipa:  libsss_autofs                             x86_64  2.9.9-3.el9               baseos      35 k
    ipa:  libstemmer                                x86_64  0-18.585svn.el9               appstream   83 k
    ipa:  libtiff                                   x86_64  4.4.0-18.el9_8.1               appstream  197 k
    ipa:  libtirpc                                  x86_64  1.3.3-9.el9               baseos      93 k
    ipa:  libtracker-sparql                         x86_64  3.1.2-3.el9_1               appstream  316 k
    ipa:  libusbx                                   x86_64  1.0.30-1.el9_8               baseos      77 k
    ipa:  libuv                                     x86_64  1:1.42.0-2.el9_4               appstream  146 k
    ipa:  libverto-libev                            x86_64  0.3.2-3.el9               baseos      13 k
    ipa:  libvorbis                                 x86_64  1:1.3.7-5.el9               appstream  192 k
    ipa:  libwayland-client                         x86_64  1.21.0-1.el9               appstream   33 k
    ipa:  libwayland-cursor                         x86_64  1.21.0-1.el9               appstream   18 k
    ipa:  libwayland-egl                            x86_64  1.21.0-1.el9               appstream   12 k
    ipa:  libwbclient                               x86_64  4.24.5-2.el9               baseos      43 k
    ipa:  libwebp                                   x86_64  1.2.0-8.el9               appstream  276 k
    ipa:  libxkbcommon                              x86_64  1.0.3-4.el9               appstream  132 k
    ipa:  libxslt                                   x86_64  1.1.34-16.el9               appstream  240 k
    ipa:  lksctp-tools                              x86_64  1.0.19-3.el9_4               baseos      96 k
    ipa:  lua                                       x86_64  5.4.4-4.el9               appstream  187 k
    ipa:  lua-posix                                 x86_64  35.0-8.el9               appstream  131 k
    ipa:  mailcap                                   noarch  2.1.49-5.el9.0.2               baseos      32 k
    ipa:  mkfontscale                               x86_64  1.2.1-3.el9               appstream   31 k
    ipa:  mod_auth_gssapi                           x86_64  1.6.3-7.el9               appstream   73 k
    ipa:  mod_lookup_identity                       x86_64  1.0.0-15.el9               appstream   27 k
    ipa:  mod_session                               x86_64  2.4.62-13.el9_8.9              appstream   49 k
    ipa:  mod_ssl                                   x86_64  1:2.4.62-13.el9_8.9            appstream  112 k
    ipa:  nfs-utils                                 x86_64  1:2.5.4-45.el9               baseos     434 k
    ipa:  nspr                                      x86_64  4.39.0-5.el9_8               appstream  134 k
    ipa:  nss                                       x86_64  3.124.0-5.el9_8               appstream  726 k
    ipa:  nss-softokn                               x86_64  3.124.0-5.el9_8               appstream  411 k
    ipa:  nss-softokn-freebl                        x86_64  3.124.0-5.el9_8               appstream  381 k
    ipa:  nss-sysinit                               x86_64  3.124.0-5.el9_8               appstream   18 k
    ipa:  nss-tools                                 x86_64  3.124.0-5.el9_8               appstream  434 k
    ipa:  nss-util                                  x86_64  3.124.0-5.el9_8               appstream   90 k
    ipa:  oddjob                                    x86_64  0.34.7-7.el9               appstream   63 k
    ipa:  oddjob-mkhomedir                          x86_64  0.34.7-7.el9               appstream   26 k
    ipa:  open-sans-fonts                           noarch  1.10-16.el9               appstream  471 k
    ipa:  opencryptoki                              x86_64  3.27.0-1.el9               baseos     324 k
    ipa:  opencryptoki-ccatok                       x86_64  3.27.0-1.el9               baseos     405 k
    ipa:  opencryptoki-libs                         x86_64  3.27.0-1.el9               baseos      93 k
    ipa:  opendnssec                                x86_64  2.1.10-4.el9               appstream  441 k
    ipa:  openldap-clients                          x86_64  2.6.13-1.el9               baseos     173 k
    ipa:  openssl-perl                              x86_64  1:3.5.10-1.el9_9               appstream   29 k
    ipa:  openssl-pkcs11                            x86_64  0.4.11-9.el9               baseos      71 k
    ipa:  opus                                      x86_64  1.3.1-10.el9               appstream  199 k
    ipa:  pango                                     x86_64  1.48.7-4.el9               appstream  299 k
    ipa:  pipewire-jack-audio-connection-kit-libs   x86_64  1.4.11-1.1.el9_9               appstream  151 k
    ipa:  pipewire-libs                             x86_64  1.4.11-1.1.el9_9               appstream  2.4 M
    ipa:  pixman                                    x86_64  0.40.0-6.el9_3               appstream  269 k
    ipa:  pki-jackson-annotations                   noarch  2.21-1.el9_8               appstream   83 k
    ipa:  pki-jackson-core                          noarch  2.21.6-1.el9_9.1               appstream  462 k
    ipa:  pki-jackson-databind                      noarch  2.21.6-1.el9_9.1               appstream  1.6 M
    ipa:  pki-jackson-jaxrs-json-provider           noarch  2.21.6-1.el9_8               appstream   21 k
    ipa:  pki-jackson-jaxrs-providers               noarch  2.21.6-1.el9_8               appstream   48 k
    ipa:  pki-jackson-module-jaxb-annotations       noarch  2.21.6-1.el9_8               appstream   47 k
    ipa:  pki-resteasy-client                       noarch  3.0.26-20.el9_9.1              appstream  161 k
    ipa:  pki-resteasy-core                         noarch  3.0.26-20.el9_9.1              appstream  806 k
    ipa:  pki-resteasy-jackson2-provider            noarch  3.0.26-20.el9_9.1              appstream   27 k
    ipa:  pki-resteasy-servlet-initializer          noarch  3.0.26-20.el9_9.1              appstream   21 k
    ipa:  policycoreutils-python-utils              noarch  3.6-9.el9               appstream   70 k
    ipa:  polkit                                    x86_64  0.117-16.el9               baseos     145 k
    ipa:  polkit-libs                               x86_64  0.117-16.el9               baseos     8.3 M
    ipa:  protobuf-c                                x86_64  1.3.3-13.el9               baseos      34 k
    ipa:  publicsuffix-list                         noarch  20210518-3.el9               appstream   82 k
    ipa:  pulseaudio-libs                           x86_64  15.0-3.el9               appstream  663 k
    ipa:  python3-argcomplete                       noarch  1.12.0-5.el9.0.1               appstream   70 k
    ipa:  python3-audit                             x86_64  3.1.5-9.el9               appstream   82 k
    ipa:  python3-augeas                            noarch  0.5.0-25.el9               appstream   27 k
    ipa:  python3-babel                             noarch  2.9.1-2.el9               appstream  5.8 M
    ipa:  python3-bind                              noarch  32:9.16.50-12.el9_9.1          appstream   63 k
    ipa:  python3-cffi                              x86_64  1.14.5-5.el9               baseos     241 k
    ipa:  python3-chardet                           noarch  4.0.0-5.el9               baseos     209 k
    ipa:  python3-cryptography                      x86_64  36.0.1-5.el9_6               baseos     1.2 M
    ipa:  python3-decorator                         noarch  4.4.2-6.el9.0.1               baseos      27 k
    ipa:  python3-distro                            noarch  1.5.0-7.el9               appstream   36 k
    ipa:  python3-dns                               noarch  2.6.1-3.el9               baseos     407 k
    ipa:  python3-gssapi                            x86_64  1.6.9-5.el9               appstream  457 k
    ipa:  python3-idm-pki                           noarch  11.7.1-2.el9_8               appstream  163 k
    ipa:  python3-idna                              noarch  2.10-8.el9_8               baseos      97 k
    ipa:  python3-ipaclient                         noarch  4.13.4-1.el9_9.2               appstream  503 k
    ipa:  python3-ipalib                            noarch  4.13.4-1.el9_9.2               appstream  614 k
    ipa:  python3-ipaserver                         noarch  4.13.4-1.el9_9.2               appstream  1.4 M
    ipa:  python3-jinja2                            noarch  2.11.3-8.el9_5               appstream  228 k
    ipa:  python3-jwcrypto                          noarch  1.6.1-1.el9_9               appstream  108 k
    ipa:  python3-kdcproxy                          noarch  1.1.0-1.el9               appstream   37 k
    ipa:  python3-ldap                              x86_64  3.4.7-1.el9               appstream  215 k
    ipa:  python3-lib389                            noarch  2.9.0-6.el9_9               appstream  995 k
    ipa:  python3-libipa_hbac                       x86_64  2.9.9-3.el9               baseos      27 k
    ipa:  python3-libsemanage                       x86_64  3.6-5.el9_6               appstream   78 k
    ipa:  python3-lxml                              x86_64  4.6.5-3.el9_8.1               appstream  1.2 M
    ipa:  python3-markupsafe                        x86_64  1.1.1-12.el9               appstream   32 k
    ipa:  python3-mod_wsgi                          x86_64  4.7.1-12.el9_6               appstream  930 k
    ipa:  python3-netaddr                           noarch  0.10.1-3.el9               appstream  1.5 M
    ipa:  python3-netifaces                         x86_64  0.10.6-15.el9               appstream   23 k
    ipa:  python3-ply                               noarch  3.11-14.el9.0.1               baseos     103 k
    ipa:  python3-policycoreutils                   noarch  3.6-9.el9               appstream  2.0 M
    ipa:  python3-psutil                            x86_64  5.8.0-12.el9               appstream  205 k
    ipa:  python3-pyasn1                            noarch  0.6.4-1.el9_9.4               appstream  138 k
    ipa:  python3-pyasn1-modules                    noarch  0.6.4-1.el9_9.4               appstream  249 k
    ipa:  python3-pycparser                         noarch  2.20-6.el9               baseos     124 k
    ipa:  python3-pysocks                           noarch  1.7.1-12.el9.0.1               baseos      34 k
    ipa:  python3-pytz                              noarch  2021.1-5.el9               appstream   47 k
    ipa:  python3-pyusb                             noarch  1.0.2-13.el9               appstream   83 k
    ipa:  python3-pyyaml                            x86_64  5.4.1-6.el9               baseos     191 k
    ipa:  python3-qrcode                            noarch  8.0-2.el9               appstream   93 k
    ipa:  python3-requests                          noarch  2.25.1-10.el9_6               baseos     115 k
    ipa:  python3-setools                           x86_64  4.4.4-1.el9               baseos     551 k
    ipa:  python3-setuptools                        noarch  53.0.0-15.el9               baseos     831 k
    ipa:  python3-sss                               x86_64  2.9.9-3.el9               baseos      28 k
    ipa:  python3-sss-murmur                        x86_64  2.9.9-3.el9               baseos      16 k
    ipa:  python3-sssdconfig                        noarch  2.9.9-3.el9               baseos      58 k
    ipa:  python3-urllib3                           noarch  1.26.5-8.el9_8.2               baseos     193 k
    ipa:  python3-yubico                            noarch  1.3.3-7.el9               appstream   60 k
    ipa:  quota                                     x86_64  1:4.09-4.el9               baseos     188 k
    ipa:  quota-nls                                 noarch  1:4.09-4.el9               baseos      76 k
    ipa:  rocky-logos-httpd                         noarch  90.17-1.el9               appstream   24 k
    ipa:  rocky-logos-ipa                           noarch  90.17-1.el9               appstream  1.5 M
    ipa:  rpcbind                                   x86_64  1.2.6-7.el9_8.1               baseos      55 k
    ipa:  rtkit                                     x86_64  0.11-29.el9               appstream   55 k
    ipa:  samba-client-libs                         x86_64  4.24.5-2.el9               baseos     3.1 M
    ipa:  samba-common                              noarch  4.24.5-2.el9               baseos     180 k
    ipa:  samba-core-libs                           x86_64  4.24.5-2.el9               baseos     483 k
    ipa:  samba-ndr-libs                            x86_64  4.24.5-2.el9               baseos     1.2 M
    ipa:  shared-mime-info                          x86_64  2.1-5.el9               baseos     372 k
    ipa:  slapi-nis                                 x86_64  0.60.0-5.el9_3               appstream  145 k
    ipa:  slf4j                                     noarch  1.7.30-16.el9               appstream   68 k
    ipa:  slf4j-jdk14                               noarch  1.7.30-16.el9               appstream   16 k
    ipa:  softhsm                                   x86_64  2.6.1-11.el9               appstream  442 k
    ipa:  sound-theme-freedesktop                   noarch  0.8-17.el9.0.1               appstream  384 k
    ipa:  sqlite                                    x86_64  3.34.1-11.el9_8               appstream  758 k
    ipa:  sscg                                      x86_64  4.0.3-2.el9               appstream   49 k
    ipa:  sssd-common-pac                           x86_64  2.9.9-3.el9               baseos      93 k
    ipa:  sssd-dbus                                 x86_64  2.9.9-3.el9               baseos     132 k
    ipa:  sssd-idp                                  x86_64  2.9.9-3.el9               appstream   39 k
    ipa:  sssd-ipa                                  x86_64  2.9.9-3.el9               baseos     285 k
    ipa:  sssd-krb5                                 x86_64  2.9.9-3.el9               baseos      69 k
    ipa:  sssd-krb5-common                          x86_64  2.9.9-3.el9               baseos      92 k
    ipa:  sssd-nfs-idmap                            x86_64  2.9.9-3.el9               baseos      36 k
    ipa:  sssd-tools                                x86_64  2.9.9-3.el9               baseos     160 k
    ipa:  tomcat                                    noarch  1:9.0.123-1.el9_9              appstream   97 k
    ipa:  tomcat-el-3.0-api                         noarch  1:9.0.123-1.el9_9              appstream  110 k
    ipa:  tomcat-jsp-2.3-api                        noarch  1:9.0.123-1.el9_9              appstream   78 k
    ipa:  tomcat-lib                                noarch  1:9.0.123-1.el9_9              appstream  6.1 M
    ipa:  tomcat-servlet-4.0-api                    noarch  1:9.0.123-1.el9_9              appstream  289 k
    ipa:  ttmkfdir                                  x86_64  3.0.9-65.el9               appstream   52 k
    ipa:  tzdata-java                               noarch  2026f-1.el9_8               appstream  145 k
    ipa:  webkit2gtk3-jsc                           x86_64  2.54.3-1.el9_9               appstream  9.1 M
    ipa:  webrtc-audio-processing                   x86_64  0.3.1-8.el9.0.1               appstream  303 k
    ipa:  wireplumber                               x86_64  0.5.12-1.el9               appstream  106 k
    ipa:  wireplumber-libs                          x86_64  0.5.12-1.el9               appstream  423 k
    ipa:  words                                     noarch  3.0-39.el9.0.1               baseos     1.2 M
    ipa:  xkeyboard-config                          noarch  2.33-2.el9.0.1               appstream  854 k
    ipa:  xml-common                                noarch  0.6.3-58.el9               appstream   31 k
    ipa:  xml-commons-apis                          noarch  1.4.01-39.el9               appstream  229 k
    ipa:  xml-commons-resolver                      noarch  1.2-42.el9               appstream  108 k
    ipa:  xorg-x11-fonts-Type1                      noarch  7.5-33.el9               appstream  499 k
    ipa: Installing weak dependencies:
    ipa:  abattis-cantarell-fonts                   noarch  0.301-4.el9               appstream  364 k
    ipa:  apr-util-openssl                          x86_64  1.6.1-23.el9_8.1               appstream   14 k
    ipa:  bash-completion                           noarch  1:2.11-5.el9               baseos     291 k
    ipa:  dconf                                     x86_64  0.40.0-6.el9               appstream  109 k
    ipa:  gtk3                                      x86_64  3.24.31-11.el9               appstream  4.8 M
    ipa:  libcanberra-gtk3                          x86_64  0.30-27.el9               appstream   31 k
    ipa:  libproxy-webkitgtk4                       x86_64  0.4.15-35.el9               appstream   21 k
    ipa:  mod_http2                                 x86_64  2.0.26-7.el9_9.1               appstream  164 k
    ipa:  mod_lua                                   x86_64  2.4.62-13.el9_8.9              appstream   61 k
    ipa:  pipewire                                  x86_64  1.4.11-1.1.el9_9               appstream  124 k
    ipa:  pipewire-alsa                             x86_64  1.4.11-1.1.el9_9               appstream   66 k
    ipa:  pipewire-jack-audio-connection-kit        x86_64  1.4.11-1.1.el9_9               appstream  7.7 k
    ipa:  pipewire-pulseaudio                       x86_64  1.4.11-1.1.el9_9               appstream  203 k
    ipa:  polkit-pkla-compat                        x86_64  0.1-21.el9               baseos      44 k
    ipa:  sssd-passkey                              x86_64  2.9.9-3.el9               baseos      44 k
    ipa:  tomcat-native                             x86_64  1:1.3.10-1.el9               epel        79 k
    ipa:  tracker                                   x86_64  3.1.2-3.el9_1               appstream  538 k
    ipa:
    ipa: Transaction Summary
    ipa: ==================================================================================================
    ipa: Install  307 Packages
    ipa: Upgrade   24 Packages
    ipa:
    ipa: Total download size: 214 M
    ipa: Downloading Packages:
    ipa: (1/331): autofs-5.1.7-68.el9.x86_64.rpm         828 kB/s | 365 kB   00:00
    ipa: (2/331): adobe-source-code-pro-fonts-2.030.1.05 1.5 MB/s | 831 kB   00:00
    ipa: (3/331): bash-completion-2.11-5.el9.noarch.rpm  1.4 MB/s | 291 kB   00:00
    ipa: (4/331): bluez-libs-5.87+1.git30db66dc971b-1.el 538 kB/s |  82 kB   00:00
    ipa: (5/331): chrony-4.8-1.el9.x86_64.rpm            2.2 MB/s | 347 kB   00:00
    ipa: (6/331): tomcat-native-1.3.10-1.el9.x86_64.rpm   91 kB/s |  79 kB   00:00
    ipa: (7/331): cups-libs-2.3.3op2-42.el9_9.x86_64.rpm 1.2 MB/s | 261 kB   00:00
    ipa: (8/331): cyrus-sasl-gssapi-2.1.27-22.el9_7.x86_ 149 kB/s |  24 kB   00:00
    ipa: (9/331): cyrus-sasl-plain-2.1.27-22.el9_7.x86_6 159 kB/s |  21 kB   00:00
    ipa: (10/331): dbus-tools-1.12.20-10.el9.x86_64.rpm  408 kB/s |  50 kB   00:00
    ipa: (11/331): freetype-2.10.4-10.el9_5.x86_64.rpm   2.5 MB/s | 386 kB   00:00
    ipa: (12/331): glib-networking-2.68.3-3.el9_9.1.x86_ 1.2 MB/s | 167 kB   00:00
    ipa: (13/331): graphite2-1.3.14-9.el9.x86_64.rpm     898 kB/s |  94 kB   00:00
    ipa: (14/331): gsettings-desktop-schemas-40.0-8.el9_ 3.6 MB/s | 665 kB   00:00
    ipa: (15/331): gssproxy-0.8.4-7.el9.x86_64.rpm       620 kB/s | 108 kB   00:00
    ipa: (16/331): harfbuzz-2.7.4-10.el9.x86_64.rpm      3.1 MB/s | 623 kB   00:00
    ipa: (17/331): json-glib-1.6.6-1.el9_9.1.x86_64.rpm  1.1 MB/s | 151 kB   00:00
    ipa: (18/331): krb5-pkinit-1.21.1-10.el9_9.2.x86_64. 380 kB/s |  61 kB   00:00
    ipa: (19/331): krb5-server-1.21.1-10.el9_9.2.x86_64. 1.3 MB/s | 296 kB   00:00
    ipa: (20/331): krb5-workstation-1.21.1-10.el9_9.2.x8 2.0 MB/s | 498 kB   00:00
    ipa: (21/331): libev-4.33-6.el9.x86_64.rpm           196 kB/s |  51 kB   00:00
    ipa: (22/331): libgusb-0.3.8-2.el9.x86_64.rpm        399 kB/s |  50 kB   00:00
    ipa: (23/331): libipa_hbac-2.9.9-3.el9.x86_64.rpm    186 kB/s |  32 kB   00:00
    ipa: (24/331): libkadm5-1.21.1-10.el9_9.2.x86_64.rpm 401 kB/s |  78 kB   00:00
    ipa: (25/331): libnfsidmap-2.5.4-45.el9.x86_64.rpm   193 kB/s |  60 kB   00:00
    ipa: (26/331): libpng-1.6.37-17.el9.x86_64.rpm       343 kB/s | 116 kB   00:00
    ipa: (27/331): libicu-67.1-10.el9_6.x86_64.rpm        11 MB/s | 9.6 MB   00:00
    ipa: (28/331): libproxy-0.4.15-35.el9.x86_64.rpm     189 kB/s |  73 kB   00:00
    ipa: (29/331): libsss_autofs-2.9.9-3.el9.x86_64.rpm  110 kB/s |  35 kB   00:00
    ipa: (30/331): libtirpc-1.3.3-9.el9.x86_64.rpm       1.1 MB/s |  93 kB   00:00
    ipa: (31/331): libusbx-1.0.30-1.el9_8.x86_64.rpm     815 kB/s |  77 kB   00:00
    ipa: (32/331): libverto-libev-0.3.2-3.el9.x86_64.rpm 110 kB/s |  13 kB   00:00
    ipa: (33/331): lksctp-tools-1.0.19-3.el9_4.x86_64.rp 1.0 MB/s |  96 kB   00:00
    ipa: (34/331): libwbclient-4.24.5-2.el9.x86_64.rpm   363 kB/s |  43 kB   00:00
    ipa: (35/331): mailcap-2.1.49-5.el9.0.2.noarch.rpm   294 kB/s |  32 kB   00:00
    ipa: (36/331): nfs-utils-2.5.4-45.el9.x86_64.rpm     3.2 MB/s | 434 kB   00:00
    ipa: (37/331): opencryptoki-3.27.0-1.el9.x86_64.rpm  2.8 MB/s | 324 kB   00:00
    ipa: (38/331): opencryptoki-ccatok-3.27.0-1.el9.x86_ 2.4 MB/s | 405 kB   00:00
    ipa: (39/331): opencryptoki-libs-3.27.0-1.el9.x86_64 1.0 MB/s |  93 kB   00:00
    ipa: (40/331): openldap-clients-2.6.13-1.el9.x86_64. 1.3 MB/s | 173 kB   00:00
    ipa: (41/331): openssl-pkcs11-0.4.11-9.el9.x86_64.rp 547 kB/s |  71 kB   00:00
    ipa: (42/331): polkit-0.117-16.el9.x86_64.rpm        1.3 MB/s | 145 kB   00:00
    ipa: (43/331): polkit-pkla-compat-0.1-21.el9.x86_64. 307 kB/s |  44 kB   00:00
    ipa: (44/331): protobuf-c-1.3.3-13.el9.x86_64.rpm    176 kB/s |  34 kB   00:00
    ipa: (45/331): python3-chardet-4.0.0-5.el9.noarch.rp 507 kB/s | 209 kB   00:00
    ipa: (46/331): python3-cffi-1.14.5-5.el9.x86_64.rpm  488 kB/s | 241 kB   00:00
    ipa: (47/331): polkit-libs-0.117-16.el9.x86_64.rpm   9.9 MB/s | 8.3 MB   00:00
    ipa: (48/331): python3-cryptography-36.0.1-5.el9_6.x 4.0 MB/s | 1.2 MB   00:00
    ipa: (49/331): python3-decorator-4.4.2-6.el9.0.1.noa  99 kB/s |  27 kB   00:00
    ipa: (50/331): python3-dns-2.6.1-3.el9.noarch.rpm    2.7 MB/s | 407 kB   00:00
    ipa: (51/331): python3-libipa_hbac-2.9.9-3.el9.x86_6 389 kB/s |  27 kB   00:00
    ipa: (52/331): python3-idna-2.10-8.el9_8.noarch.rpm  937 kB/s |  97 kB   00:00
    ipa: (53/331): python3-ply-3.11-14.el9.0.1.noarch.rp 894 kB/s | 103 kB   00:00
    ipa: (54/331): python3-pycparser-2.20-6.el9.noarch.r 1.1 MB/s | 124 kB   00:00
    ipa: (55/331): python3-pysocks-1.7.1-12.el9.0.1.noar 320 kB/s |  34 kB   00:00
    ipa: (56/331): python3-pyyaml-5.4.1-6.el9.x86_64.rpm 1.6 MB/s | 191 kB   00:00
    ipa: (57/331): python3-requests-2.25.1-10.el9_6.noar 1.1 MB/s | 115 kB   00:00
    ipa: (58/331): python3-setools-4.4.4-1.el9.x86_64.rp 4.4 MB/s | 551 kB   00:00
    ipa: (59/331): python3-sss-2.9.9-3.el9.x86_64.rpm    364 kB/s |  28 kB   00:00
    ipa: (60/331): python3-setuptools-53.0.0-15.el9.noar 4.5 MB/s | 831 kB   00:00
    ipa: (61/331): python3-sss-murmur-2.9.9-3.el9.x86_64 102 kB/s |  16 kB   00:00
    ipa: (62/331): python3-sssdconfig-2.9.9-3.el9.noarch 685 kB/s |  58 kB   00:00
    ipa: (63/331): quota-4.09-4.el9.x86_64.rpm           2.0 MB/s | 188 kB   00:00
    ipa: (64/331): python3-urllib3-1.26.5-8.el9_8.2.noar 1.3 MB/s | 193 kB   00:00
    ipa: (65/331): quota-nls-4.09-4.el9.noarch.rpm       569 kB/s |  76 kB   00:00
    ipa: (66/331): rpcbind-1.2.6-7.el9_8.1.x86_64.rpm    600 kB/s |  55 kB   00:00
    ipa: (67/331): samba-common-4.24.5-2.el9.noarch.rpm  1.2 MB/s | 180 kB   00:00
    ipa: (68/331): samba-core-libs-4.24.5-2.el9.x86_64.r 1.4 MB/s | 483 kB   00:00
    ipa: (69/331): samba-client-libs-4.24.5-2.el9.x86_64 6.1 MB/s | 3.1 MB   00:00
    ipa: (70/331): samba-ndr-libs-4.24.5-2.el9.x86_64.rp 4.5 MB/s | 1.2 MB   00:00
    ipa: (71/331): shared-mime-info-2.1-5.el9.x86_64.rpm 1.8 MB/s | 372 kB   00:00
    ipa: (72/331): sssd-common-pac-2.9.9-3.el9.x86_64.rp 962 kB/s |  93 kB   00:00
    ipa: (73/331): sssd-dbus-2.9.9-3.el9.x86_64.rpm      1.1 MB/s | 132 kB   00:00
    ipa: (74/331): sssd-ipa-2.9.9-3.el9.x86_64.rpm       1.9 MB/s | 285 kB   00:00
    ipa: (75/331): sssd-krb5-2.9.9-3.el9.x86_64.rpm      818 kB/s |  69 kB   00:00
    ipa: (76/331): sssd-krb5-common-2.9.9-3.el9.x86_64.r 873 kB/s |  92 kB   00:00
    ipa: (77/331): sssd-nfs-idmap-2.9.9-3.el9.x86_64.rpm 308 kB/s |  36 kB   00:00
    ipa: (78/331): sssd-passkey-2.9.9-3.el9.x86_64.rpm   673 kB/s |  44 kB   00:00
    ipa: (79/331): sssd-tools-2.9.9-3.el9.x86_64.rpm     1.5 MB/s | 160 kB   00:00
    ipa: (80/331): words-3.0-39.el9.0.1.noarch.rpm       6.0 MB/s | 1.2 MB   00:00
    ipa: (81/331): 389-ds-base-2.9.0-6.el9_9.x86_64.rpm  6.6 MB/s | 2.9 MB   00:00
    ipa: (82/331): 389-ds-base-libs-2.9.0-6.el9_9.x86_64 2.8 MB/s | 1.5 MB   00:00
    ipa: (83/331): abattis-cantarell-fonts-0.301-4.el9.n 849 kB/s | 364 kB   00:00
    ipa: (84/331): adwaita-cursor-theme-40.1.1-3.el9.noa 4.1 MB/s | 623 kB   00:00
    ipa: (85/331): alsa-lib-1.2.16.1-1.el9.x86_64.rpm    3.3 MB/s | 529 kB   00:00
    ipa: (86/331): apache-commons-cli-1.4-20.el9.noarch. 177 kB/s |  69 kB   00:00
    ipa: (87/331): apache-commons-codec-1.15-10.el9.noar 604 kB/s | 300 kB   00:00
    ipa: (88/331): adwaita-icon-theme-40.1.1-3.el9.noarc  10 MB/s |  11 MB   00:01
    ipa: (89/331): apache-commons-io-2.8.0-12.el9.noarch 438 kB/s | 282 kB   00:00
    ipa: (90/331): apache-commons-lang3-3.12.0-10.el9.no 1.6 MB/s | 557 kB   00:00
    ipa: (91/331): apache-commons-logging-1.2-33.el9.noa 656 kB/s |  75 kB   00:00
    ipa: (92/331): apr-1.7.0-12.el9_3.x86_64.rpm         1.1 MB/s | 122 kB   00:00
    ipa: (93/331): apache-commons-net-3.6-17.el9.noarch. 1.9 MB/s | 288 kB   00:00
    ipa: (94/331): apr-util-1.6.1-23.el9_8.1.x86_64.rpm  633 kB/s |  94 kB   00:00
    ipa: (95/331): apr-util-bdb-1.6.1-23.el9_8.1.x86_64. 131 kB/s |  12 kB   00:00
    ipa: (96/331): apr-util-openssl-1.6.1-23.el9_8.1.x86 190 kB/s |  14 kB   00:00
    ipa: (97/331): at-spi2-atk-2.38.0-4.el9.x86_64.rpm   741 kB/s |  86 kB   00:00
    ipa: (98/331): at-spi2-core-2.40.3-1.el9.x86_64.rpm  1.4 MB/s | 176 kB   00:00
    ipa: (99/331): atk-2.36.0-5.el9.x86_64.rpm           2.4 MB/s | 270 kB   00:00
    ipa: (100/331): augeas-libs-1.14.1-3.el9.x86_64.rpm  1.9 MB/s | 373 kB   00:00
    ipa: (101/331): bind-9.16.50-12.el9_9.1.x86_64.rpm   2.6 MB/s | 500 kB   00:00
    ipa: (102/331): bind-dnssec-doc-9.16.50-12.el9_9.1.n 524 kB/s |  47 kB   00:00
    ipa: (103/331): bind-dnssec-utils-9.16.50-12.el9_9.1 1.3 MB/s | 115 kB   00:00
    ipa: (104/331): bind-dyndb-ldap-11.11-4.el9.x86_64.r 716 kB/s | 104 kB   00:00
    ipa: (105/331): bind-libs-9.16.50-12.el9_9.1.x86_64. 6.0 MB/s | 1.3 MB   00:00
    ipa: (106/331): bind-license-9.16.50-12.el9_9.1.noar 118 kB/s |  15 kB   00:00
    ipa: (107/331): bind-utils-9.16.50-12.el9_9.1.x86_64 1.6 MB/s | 206 kB   00:00
    ipa: (108/331): cairo-gobject-1.17.4-7.el9.x86_64.rp 163 kB/s |  18 kB   00:00
    ipa: (109/331): cairo-1.17.4-7.el9.x86_64.rpm        3.4 MB/s | 659 kB   00:00
    ipa: (110/331): certmonger-0.79.21-1.el9.x86_64.rpm  3.1 MB/s | 601 kB   00:00
    ipa: (111/331): checkpolicy-3.6-1.el9.x86_64.rpm     2.4 MB/s | 352 kB   00:00
    ipa: (112/331): colord-libs-1.4.5-6.el9_6.x86_64.rpm 2.4 MB/s | 228 kB   00:00
    ipa: (113/331): copy-jdk-configs-4.0-3.el9.0.1.noarc 237 kB/s |  27 kB   00:00
    ipa: (114/331): cyrus-sasl-md5-2.1.27-22.el9_7.x86_6 350 kB/s |  40 kB   00:00
    ipa: (115/331): dconf-0.40.0-6.el9.x86_64.rpm        765 kB/s | 109 kB   00:00
    ipa: (116/331): fdk-aac-free-2.0.0-8.el9.x86_64.rpm  1.5 MB/s | 324 kB   00:00
    ipa: (117/331): ecj-4.20-17.el9.noarch.rpm           5.4 MB/s | 1.9 MB   00:00
    ipa: (118/331): fftw-libs-single-3.3.8-14.el9.x86_64 3.2 MB/s | 935 kB   00:00
    ipa: (119/331): flac-libs-1.3.3-10.el9_2.1.x86_64.rp 1.2 MB/s | 217 kB   00:00
    ipa: (120/331): fontawesome-fonts-4.7.0-13.el9.noarc 2.2 MB/s | 204 kB   00:00
    ipa: (121/331): fontconfig-2.14.0-2.el9_1.x86_64.rpm 2.2 MB/s | 274 kB   00:00
    ipa: (122/331): fribidi-1.0.10-6.el9.2.x86_64.rpm    732 kB/s |  84 kB   00:00
    ipa: (123/331): fstrm-0.6.1-3.el9.x86_64.rpm         373 kB/s |  27 kB   00:00
    ipa: (124/331): gdk-pixbuf2-2.42.6-6.el9_7.1.x86_64. 4.1 MB/s | 465 kB   00:00
    ipa: (125/331): gdk-pixbuf2-modules-2.42.6-6.el9_7.1 644 kB/s |  84 kB   00:00
    ipa: (126/331): gsm-1.0.19-6.el9.x86_64.rpm          262 kB/s |  33 kB   00:00
    ipa: (127/331): gtk-update-icon-cache-3.24.31-11.el9 282 kB/s |  32 kB   00:00
    ipa: (128/331): gstreamer1-1.22.12-3.el9_9.1.x86_64. 4.2 MB/s | 1.4 MB   00:00
    ipa: (129/331): gtk3-3.24.31-11.el9.x86_64.rpm       8.7 MB/s | 4.8 MB   00:00
    ipa: (130/331): hicolor-icon-theme-0.17-13.el9.noarc 146 kB/s |  66 kB   00:00
    ipa: (131/331): httpcomponents-client-4.5.13-7.el9.n 2.6 MB/s | 655 kB   00:00
    ipa: (132/331): httpcomponents-core-4.4.13-11.el9.no 4.3 MB/s | 630 kB   00:00
    ipa: (133/331): httpd-2.4.62-13.el9_8.9.x86_64.rpm   287 kB/s |  47 kB   00:00
    ipa: (134/331): httpd-core-2.4.62-13.el9_8.9.x86_64. 7.0 MB/s | 1.4 MB   00:00
    ipa: (135/331): httpd-filesystem-2.4.62-13.el9_8.9.n 101 kB/s |  14 kB   00:00
    ipa: (136/331): httpd-tools-2.4.62-13.el9_8.9.x86_64 458 kB/s |  81 kB   00:00
    ipa: (137/331): idm-jss-tomcat-5.7.0-1.el9.x86_64.rp 430 kB/s |  39 kB   00:00
    ipa: (138/331): idm-jss-5.7.0-1.el9.x86_64.rpm       6.4 MB/s | 1.4 MB   00:00
    ipa: (139/331): idm-ldapjdk-5.6.0-1.el9.noarch.rpm   1.9 MB/s | 468 kB   00:00
    ipa: (140/331): idm-pki-acme-11.7.1-2.el9_8.noarch.r 839 kB/s | 183 kB   00:00
    ipa: (141/331): idm-pki-base-11.7.1-2.el9_8.noarch.r 1.9 MB/s | 258 kB   00:00
    ipa: (142/331): idm-pki-ca-11.7.1-2.el9_8.noarch.rpm 7.3 MB/s | 2.0 MB   00:00
    ipa: (143/331): idm-pki-java-11.7.1-2.el9_8.noarch.r 2.2 MB/s | 733 kB   00:00
    ipa: (144/331): idm-pki-kra-11.7.1-2.el9_8.noarch.rp 1.2 MB/s | 392 kB   00:00
    ipa: (145/331): idm-pki-server-11.7.1-2.el9_8.noarch 9.0 MB/s | 3.4 MB   00:00
    ipa: (146/331): ipa-client-4.13.4-1.el9_9.2.x86_64.r 509 kB/s | 135 kB   00:00
    ipa: (147/331): idm-pki-tools-11.7.1-2.el9_8.x86_64. 2.3 MB/s | 916 kB   00:00
    ipa: (148/331): ipa-client-common-4.13.4-1.el9_9.2.n 453 kB/s |  46 kB   00:00
    ipa: (149/331): ipa-common-4.13.4-1.el9_9.2.noarch.r 2.7 MB/s | 816 kB   00:00
    ipa: (150/331): ipa-healthcheck-core-0.19-1.el9.noar 246 kB/s |  57 kB   00:00
    ipa: (151/331): ipa-selinux-4.13.4-1.el9_9.2.noarch. 210 kB/s |  41 kB   00:00
    ipa: (152/331): ipa-server-dns-4.13.4-1.el9_9.2.noar 374 kB/s |  55 kB   00:00
    ipa: (153/331): ipa-server-4.13.4-1.el9_9.2.x86_64.r 1.5 MB/s | 415 kB   00:00
    ipa: (154/331): ipa-server-common-4.13.4-1.el9_9.2.n 6.9 MB/s | 2.9 MB   00:00
    ipa: (155/331): jakarta-activation-1.2.2-8.el9.noarc 275 kB/s |  77 kB   00:00
    ipa: (156/331): jakarta-annotations-1.3.5-16.el9.noa 324 kB/s |  44 kB   00:00
    ipa: (157/331): java-17-openjdk-17.0.21.1.2-2.2.el9. 2.6 MB/s | 428 kB   00:00
    ipa: (158/331): javapackages-filesystem-6.4.0-1.el9.  28 kB/s |  10 kB   00:00
    ipa: (159/331): java-17-openjdk-devel-17.0.21.1.2-2. 5.6 MB/s | 4.7 MB   00:00
    ipa: (160/331): javapackages-tools-6.4.0-1.el9.noarc  57 kB/s |  31 kB   00:00
    ipa: (161/331): jaxb-api-2.3.3-5.el9.0.1.noarch.rpm  247 kB/s | 108 kB   00:00
    ipa: (162/331): jbigkit-libs-2.1-23.el9.x86_64.rpm   102 kB/s |  52 kB   00:00
    ipa: (163/331): jboss-jaxrs-2.0-api-1.0.0-16.el9.0.1 210 kB/s | 111 kB   00:00
    ipa: (164/331): jboss-logging-3.4.1-9.el9.0.1.noarch 123 kB/s |  57 kB   00:00
    ipa: (165/331): jboss-logging-tools-2.2.1-7.el9.noar 589 kB/s | 220 kB   00:00
    ipa: (166/331): jdeparser-2.0.3-12.el9.noarch.rpm    703 kB/s | 216 kB   00:00
    ipa: (167/331): lcms2-2.12-3.el9.x86_64.rpm          316 kB/s | 166 kB   00:00
    ipa: (168/331): ldns-1.7.1-13.el9.x86_64.rpm         353 kB/s | 161 kB   00:00
    ipa: (169/331): libXcomposite-0.4.5-7.el9.x86_64.rpm  46 kB/s |  23 kB   00:00
    ipa: (170/331): libXcursor-1.2.0-7.el9.x86_64.rpm     57 kB/s |  30 kB   00:00
    ipa: (171/331): java-17-openjdk-headless-17.0.21.1.2 9.5 MB/s |  44 MB   00:04
    ipa: (172/331): libXdamage-1.1.5-7.el9.x86_64.rpm     17 kB/s |  22 kB   00:01
    ipa: (173/331): libXfixes-5.0.3-16.el9.x86_64.rpm     15 kB/s |  19 kB   00:01
    ipa: (174/331): libXi-1.7.10-8.el9_8.3.x86_64.rpm    552 kB/s |  39 kB   00:00
    ipa: (175/331): libXft-2.3.3-8.el9.x86_64.rpm        630 kB/s |  61 kB   00:00
    ipa: (176/331): libXinerama-1.1.4-10.el9.x86_64.rpm  121 kB/s |  14 kB   00:00
    ipa: (177/331): libXrandr-1.5.2-8.el9.x86_64.rpm     352 kB/s |  27 kB   00:00
    ipa: (178/331): libXrender-0.9.10-17.el9_9.1.x86_64. 388 kB/s |  26 kB   00:00
    ipa: (179/331): libXtst-1.2.3-16.el9_8.1.x86_64.rpm  208 kB/s |  20 kB   00:00
    ipa: (180/331): libasyncns-0.8-22.el9.x86_64.rpm     322 kB/s |  29 kB   00:00
    ipa: (181/331): libcanberra-0.30-27.el9.x86_64.rpm   947 kB/s |  85 kB   00:00
    ipa: (182/331): libcanberra-gtk3-0.30-27.el9.x86_64. 309 kB/s |  31 kB   00:00
    ipa: (183/331): libdb-utils-5.3.28-57.el9_6.x86_64.r 1.1 MB/s | 137 kB   00:00
    ipa: (184/331): libepoxy-1.5.5-4.el9.x86_64.rpm      1.6 MB/s | 244 kB   00:00
    ipa: (185/331): libfontenc-1.1.3-17.el9_9.1.x86_64.r 219 kB/s |  29 kB   00:00
    ipa: (186/331): libjose-14-1.el9.x86_64.rpm          575 kB/s |  63 kB   00:00
    ipa: (187/331): libjpeg-turbo-2.0.90-7.el9.x86_64.rp 1.8 MB/s | 174 kB   00:00
    ipa: (188/331): libldac-2.0.2.3-10.el9.x86_64.rpm    387 kB/s |  40 kB   00:00
    ipa: (189/331): libmaxminddb-1.5.2-4.el9.x86_64.rpm  270 kB/s |  32 kB   00:00
    ipa: (190/331): libnsl2-2.0.0-1.el9.0.1.x86_64.rpm   383 kB/s |  30 kB   00:00
    ipa: (191/331): libogg-1.3.4-6.el9.x86_64.rpm        302 kB/s |  32 kB   00:00
    ipa: (192/331): libproxy-webkitgtk4-0.4.15-35.el9.x8 203 kB/s |  21 kB   00:00
    ipa: (193/331): libsbc-1.4-10.el9.x86_64.rpm         469 kB/s |  43 kB   00:00
    ipa: (194/331): libsndfile-1.0.31-10.el9.x86_64.rpm  1.2 MB/s | 205 kB   00:00
    ipa: (195/331): libsoup-2.72.0-17.el9_9.6.x86_64.rpm 2.2 MB/s | 391 kB   00:00
    ipa: (196/331): libstemmer-0-18.585svn.el9.x86_64.rp 819 kB/s |  83 kB   00:00
    ipa: (197/331): libtiff-4.4.0-18.el9_8.1.x86_64.rpm  1.8 MB/s | 197 kB   00:00
    ipa: (198/331): libtracker-sparql-3.1.2-3.el9_1.x86_ 2.3 MB/s | 316 kB   00:00
    ipa: (199/331): libuv-1.42.0-2.el9_4.x86_64.rpm      939 kB/s | 146 kB   00:00
    ipa: (200/331): libwayland-client-1.21.0-1.el9.x86_6 295 kB/s |  33 kB   00:00
    ipa: (201/331): libvorbis-1.3.7-5.el9.x86_64.rpm     1.1 MB/s | 192 kB   00:00
    ipa: (202/331): libwayland-cursor-1.21.0-1.el9.x86_6 116 kB/s |  18 kB   00:00
    ipa: (203/331): libwayland-egl-1.21.0-1.el9.x86_64.r  94 kB/s |  12 kB   00:00
    ipa: (204/331): libwebp-1.2.0-8.el9.x86_64.rpm       2.0 MB/s | 276 kB   00:00
    ipa: (205/331): libxkbcommon-1.0.3-4.el9.x86_64.rpm  709 kB/s | 132 kB   00:00
    ipa: (206/331): libxslt-1.1.34-16.el9.x86_64.rpm     1.2 MB/s | 240 kB   00:00
    ipa: (207/331): lua-5.4.4-4.el9.x86_64.rpm           1.2 MB/s | 187 kB   00:00
    ipa: (208/331): mkfontscale-1.2.1-3.el9.x86_64.rpm   314 kB/s |  31 kB   00:00
    ipa: (209/331): lua-posix-35.0-8.el9.x86_64.rpm      868 kB/s | 131 kB   00:00
    ipa: (210/331): mod_auth_gssapi-1.6.3-7.el9.x86_64.r 510 kB/s |  73 kB   00:00
    ipa: (211/331): mod_http2-2.0.26-7.el9_9.1.x86_64.rp 1.3 MB/s | 164 kB   00:00
    ipa: (212/331): mod_lookup_identity-1.0.0-15.el9.x86 319 kB/s |  27 kB   00:00
    ipa: (213/331): mod_lua-2.4.62-13.el9_8.9.x86_64.rpm 532 kB/s |  61 kB   00:00
    ipa: (214/331): mod_session-2.4.62-13.el9_8.9.x86_64 329 kB/s |  49 kB   00:00
    ipa: (215/331): mod_ssl-2.4.62-13.el9_8.9.x86_64.rpm 930 kB/s | 112 kB   00:00
    ipa: (216/331): nspr-4.39.0-5.el9_8.x86_64.rpm       889 kB/s | 134 kB   00:00
    ipa: (217/331): nss-3.124.0-5.el9_8.x86_64.rpm       3.4 MB/s | 726 kB   00:00
    ipa: (218/331): nss-softokn-3.124.0-5.el9_8.x86_64.r 2.3 MB/s | 411 kB   00:00
    ipa: (219/331): nss-softokn-freebl-3.124.0-5.el9_8.x 1.8 MB/s | 381 kB   00:00
    ipa: (220/331): nss-sysinit-3.124.0-5.el9_8.x86_64.r 119 kB/s |  18 kB   00:00
    ipa: (221/331): nss-tools-3.124.0-5.el9_8.x86_64.rpm 3.5 MB/s | 434 kB   00:00
    ipa: (222/331): oddjob-0.34.7-7.el9.x86_64.rpm       501 kB/s |  63 kB   00:00
    ipa: (223/331): nss-util-3.124.0-5.el9_8.x86_64.rpm  553 kB/s |  90 kB   00:00
    ipa: (224/331): oddjob-mkhomedir-0.34.7-7.el9.x86_64 283 kB/s |  26 kB   00:00
    ipa: (225/331): open-sans-fonts-1.10-16.el9.noarch.r 3.3 MB/s | 471 kB   00:00
    ipa: (226/331): openssl-perl-3.5.10-1.el9_9.x86_64.r 414 kB/s |  29 kB   00:00
    ipa: (227/331): opendnssec-2.1.10-4.el9.x86_64.rpm   899 kB/s | 441 kB   00:00
    ipa: (228/331): opus-1.3.1-10.el9.x86_64.rpm         358 kB/s | 199 kB   00:00
    ipa: (229/331): pango-1.48.7-4.el9.x86_64.rpm        420 kB/s | 299 kB   00:00
    ipa: (230/331): pipewire-1.4.11-1.1.el9_9.x86_64.rpm 344 kB/s | 124 kB   00:00
    ipa: (231/331): pipewire-alsa-1.4.11-1.1.el9_9.x86_6 288 kB/s |  66 kB   00:00
    ipa: (232/331): pipewire-jack-audio-connection-kit-1  72 kB/s | 7.7 kB   00:00
    ipa: (233/331): pipewire-jack-audio-connection-kit-l 909 kB/s | 151 kB   00:00
    ipa: (234/331): pipewire-pulseaudio-1.4.11-1.1.el9_9 840 kB/s | 203 kB   00:00
    ipa: (235/331): pipewire-libs-1.4.11-1.1.el9_9.x86_6 6.9 MB/s | 2.4 MB   00:00
    ipa: (236/331): pixman-0.40.0-6.el9_3.x86_64.rpm     1.8 MB/s | 269 kB   00:00
    ipa: (237/331): pki-jackson-annotations-2.21-1.el9_8 741 kB/s |  83 kB   00:00
    ipa: (238/331): pki-jackson-core-2.21.6-1.el9_9.1.no 3.1 MB/s | 462 kB   00:00
    ipa: (239/331): pki-jackson-jaxrs-json-provider-2.21 134 kB/s |  21 kB   00:00
    ipa: (240/331): pki-jackson-databind-2.21.6-1.el9_9. 5.5 MB/s | 1.6 MB   00:00
    ipa: (241/331): pki-jackson-jaxrs-providers-2.21.6-1 335 kB/s |  48 kB   00:00
    ipa: (242/331): pki-jackson-module-jaxb-annotations- 316 kB/s |  47 kB   00:00
    ipa: (243/331): pki-resteasy-client-3.0.26-20.el9_9. 1.2 MB/s | 161 kB   00:00
    ipa: (244/331): pki-resteasy-core-3.0.26-20.el9_9.1. 4.4 MB/s | 806 kB   00:00
    ipa: (245/331): pki-resteasy-jackson2-provider-3.0.2 159 kB/s |  27 kB   00:00
    ipa: (246/331): pki-resteasy-servlet-initializer-3.0 214 kB/s |  21 kB   00:00
    ipa: (247/331): policycoreutils-python-utils-3.6-9.e 864 kB/s |  70 kB   00:00
    ipa: (248/331): publicsuffix-list-20210518-3.el9.noa 799 kB/s |  82 kB   00:00
    ipa: (249/331): pulseaudio-libs-15.0-3.el9.x86_64.rp 4.0 MB/s | 663 kB   00:00
    ipa: (250/331): python3-argcomplete-1.12.0-5.el9.0.1 605 kB/s |  70 kB   00:00
    ipa: (251/331): python3-audit-3.1.5-9.el9.x86_64.rpm 645 kB/s |  82 kB   00:00
    ipa: (252/331): python3-augeas-0.5.0-25.el9.noarch.r 382 kB/s |  27 kB   00:00
    ipa: (253/331): python3-bind-9.16.50-12.el9_9.1.noar 637 kB/s |  63 kB   00:00
    ipa: (254/331): python3-distro-1.5.0-7.el9.noarch.rp 171 kB/s |  36 kB   00:00
    ipa: (255/331): python3-babel-2.9.1-2.el9.noarch.rpm 9.7 MB/s | 5.8 MB   00:00
    ipa: (256/331): python3-gssapi-1.6.9-5.el9.x86_64.rp 1.0 MB/s | 457 kB   00:00
    ipa: (257/331): python3-idm-pki-11.7.1-2.el9_8.noarc 365 kB/s | 163 kB   00:00
    ipa: (258/331): python3-ipaclient-4.13.4-1.el9_9.2.n 4.0 MB/s | 503 kB   00:00
    ipa: (259/331): python3-ipalib-4.13.4-1.el9_9.2.noar 4.5 MB/s | 614 kB   00:00
    ipa: (260/331): python3-ipaserver-4.13.4-1.el9_9.2.n 6.9 MB/s | 1.4 MB   00:00
    ipa: (261/331): python3-jinja2-2.11.3-8.el9_5.noarch 1.3 MB/s | 228 kB   00:00
    ipa: (262/331): python3-jwcrypto-1.6.1-1.el9_9.noarc 1.2 MB/s | 108 kB   00:00
    ipa: (263/331): python3-kdcproxy-1.1.0-1.el9.noarch. 390 kB/s |  37 kB   00:00
    ipa: (264/331): python3-ldap-3.4.7-1.el9.x86_64.rpm  1.6 MB/s | 215 kB   00:00
    ipa: (265/331): python3-lib389-2.9.0-6.el9_9.noarch. 4.5 MB/s | 995 kB   00:00
    ipa: (266/331): python3-libsemanage-3.6-5.el9_6.x86_ 638 kB/s |  78 kB   00:00
    ipa: (267/331): python3-lxml-4.6.5-3.el9_8.1.x86_64. 5.1 MB/s | 1.2 MB   00:00
    ipa: (268/331): python3-markupsafe-1.1.1-12.el9.x86_ 334 kB/s |  32 kB   00:00
    ipa: (269/331): python3-mod_wsgi-4.7.1-12.el9_6.x86_ 4.2 MB/s | 930 kB   00:00
    ipa: (270/331): python3-netaddr-0.10.1-3.el9.noarch. 5.6 MB/s | 1.5 MB   00:00
    ipa: (271/331): python3-netifaces-0.10.6-15.el9.x86_  87 kB/s |  23 kB   00:00
    ipa: (272/331): python3-policycoreutils-3.6-9.el9.no 6.3 MB/s | 2.0 MB   00:00
    ipa: (273/331): python3-psutil-5.8.0-12.el9.x86_64.r 866 kB/s | 205 kB   00:00
    ipa: (274/331): python3-pyasn1-0.6.4-1.el9_9.4.noarc 904 kB/s | 138 kB   00:00
    ipa: (275/331): python3-pyasn1-modules-0.6.4-1.el9_9 2.6 MB/s | 249 kB   00:00
    ipa: (276/331): python3-pytz-2021.1-5.el9.noarch.rpm 428 kB/s |  47 kB   00:00
    ipa: (277/331): python3-pyusb-1.0.2-13.el9.noarch.rp 725 kB/s |  83 kB   00:00
    ipa: (278/331): python3-qrcode-8.0-2.el9.noarch.rpm  1.1 MB/s |  93 kB   00:00
    ipa: (279/331): python3-yubico-1.3.3-7.el9.noarch.rp 559 kB/s |  60 kB   00:00
    ipa: (280/331): rocky-logos-httpd-90.17-1.el9.noarch 209 kB/s |  24 kB   00:00
    ipa: (281/331): rtkit-0.11-29.el9.x86_64.rpm         522 kB/s |  55 kB   00:00
    ipa: (282/331): slapi-nis-0.60.0-5.el9_3.x86_64.rpm  846 kB/s | 145 kB   00:00
    ipa: (283/331): rocky-logos-ipa-90.17-1.el9.noarch.r 5.9 MB/s | 1.5 MB   00:00
    ipa: (284/331): slf4j-1.7.30-16.el9.noarch.rpm       464 kB/s |  68 kB   00:00
    ipa: (285/331): slf4j-jdk14-1.7.30-16.el9.noarch.rpm 200 kB/s |  16 kB   00:00
    ipa: (286/331): softhsm-2.6.1-11.el9.x86_64.rpm      4.3 MB/s | 442 kB   00:00
    ipa: (287/331): sound-theme-freedesktop-0.8-17.el9.0 2.0 MB/s | 384 kB   00:00
    ipa: (288/331): sqlite-3.34.1-11.el9_8.x86_64.rpm    3.6 MB/s | 758 kB   00:00
    ipa: (289/331): sscg-4.0.3-2.el9.x86_64.rpm          333 kB/s |  49 kB   00:00
    ipa: (290/331): sssd-idp-2.9.9-3.el9.x86_64.rpm      508 kB/s |  39 kB   00:00
    ipa: (291/331): tomcat-9.0.123-1.el9_9.noarch.rpm    971 kB/s |  97 kB   00:00
    ipa: (292/331): tomcat-el-3.0-api-9.0.123-1.el9_9.no 1.0 MB/s | 110 kB   00:00
    ipa: (293/331): tomcat-jsp-2.3-api-9.0.123-1.el9_9.n 656 kB/s |  78 kB   00:00
    ipa: (294/331): tomcat-servlet-4.0-api-9.0.123-1.el9 1.6 MB/s | 289 kB   00:00
    ipa: (295/331): tracker-3.1.2-3.el9_1.x86_64.rpm     1.8 MB/s | 538 kB   00:00
    ipa: (296/331): ttmkfdir-3.0.9-65.el9.x86_64.rpm     223 kB/s |  52 kB   00:00
    ipa: (297/331): tomcat-lib-9.0.123-1.el9_9.noarch.rp 8.7 MB/s | 6.1 MB   00:00
    ipa: (298/331): tzdata-java-2026f-1.el9_8.noarch.rpm 370 kB/s | 145 kB   00:00
    ipa: (299/331): wireplumber-0.5.12-1.el9.x86_64.rpm  297 kB/s | 106 kB   00:00
    ipa: (300/331): webrtc-audio-processing-0.3.1-8.el9. 728 kB/s | 303 kB   00:00
    ipa: (301/331): webkit2gtk3-jsc-2.54.3-1.el9_9.x86_6 8.9 MB/s | 9.1 MB   00:01
    ipa: (302/331): wireplumber-libs-0.5.12-1.el9.x86_64 1.0 MB/s | 423 kB   00:00
    ipa: (303/331): xkeyboard-config-2.33-2.el9.0.1.noar 2.2 MB/s | 854 kB   00:00
    ipa: (304/331): xml-common-0.6.3-58.el9.noarch.rpm   185 kB/s |  31 kB   00:00
    ipa: (305/331): xml-commons-apis-1.4.01-39.el9.noarc 1.6 MB/s | 229 kB   00:00
    ipa: (306/331): xml-commons-resolver-1.2-42.el9.noar 1.1 MB/s | 108 kB   00:00
    ipa: (307/331): xorg-x11-fonts-Type1-7.5-33.el9.noar 3.3 MB/s | 499 kB   00:00
    ipa: (308/331): audit-3.1.5-9.el9.x86_64.rpm         1.5 MB/s | 253 kB   00:00
    ipa: (309/331): audit-libs-3.1.5-9.el9.x86_64.rpm    944 kB/s | 121 kB   00:00
    ipa: (310/331): curl-7.76.1-44.el9_9.1.x86_64.rpm    3.2 MB/s | 294 kB   00:00
    ipa: (311/331): dbus-libs-1.12.20-10.el9.x86_64.rpm  1.1 MB/s | 151 kB   00:00
    ipa: (312/331): krb5-libs-1.21.1-10.el9_9.2.x86_64.r 4.1 MB/s | 759 kB   00:00
    ipa: (313/331): libcurl-7.76.1-44.el9_9.1.x86_64.rpm 1.6 MB/s | 286 kB   00:00
    ipa: (314/331): libldb-4.24.5-2.el9.x86_64.rpm       1.1 MB/s | 181 kB   00:00
    ipa: (315/331): libsss_certmap-2.9.9-3.el9.x86_64.rp 1.0 MB/s |  87 kB   00:00
    ipa: (316/331): libsss_idmap-2.9.9-3.el9.x86_64.rpm  467 kB/s |  38 kB   00:00
    ipa: (317/331): libsss_nss_idmap-2.9.9-3.el9.x86_64. 415 kB/s |  42 kB   00:00
    ipa: (318/331): libsss_sudo-2.9.9-3.el9.x86_64.rpm   294 kB/s |  32 kB   00:00
    ipa: (319/331): libtalloc-2.4.4-1.el9.x86_64.rpm     437 kB/s |  33 kB   00:00
    ipa: (320/331): libtdb-1.4.15-1.el9.x86_64.rpm       486 kB/s |  53 kB   00:00
    ipa: (321/331): openldap-2.6.13-1.el9.x86_64.rpm     2.1 MB/s | 266 kB   00:00
    ipa: (322/331): openssl-3.5.10-1.el9_9.x86_64.rpm    4.8 MB/s | 1.4 MB   00:00
    ipa: (323/331): openssl-fips-provider-3.5.10-1.el9_9 2.6 MB/s | 817 kB   00:00
    ipa: (324/331): openssl-libs-3.5.10-1.el9_9.x86_64.r 6.2 MB/s | 2.3 MB   00:00
    ipa: (325/331): selinux-policy-38.1.86-1.el9.noarch. 323 kB/s |  41 kB   00:00
    ipa: (326/331): policycoreutils-3.6-9.el9.x86_64.rpm 1.2 MB/s | 205 kB   00:00
    ipa: (327/331): sssd-client-2.9.9-3.el9.x86_64.rpm   921 kB/s | 152 kB   00:00
    ipa: (328/331): sssd-common-2.9.9-3.el9.x86_64.rpm   3.6 MB/s | 1.6 MB   00:00
    ipa: (329/331): sssd-kcm-2.9.9-3.el9.x86_64.rpm      268 kB/s | 106 kB   00:00
    ipa: (330/331): selinux-policy-targeted-38.1.86-1.el 7.4 MB/s | 6.6 MB   00:00
    ipa: (331/331): openssl-devel-3.5.10-1.el9_9.x86_64. 7.4 MB/s | 3.5 MB   00:00
    ipa: --------------------------------------------------------------------------------
    ipa: Total                                           6.3 MB/s | 214 MB   00:33
    ipa: Running transaction check
    ipa: Transaction check succeeded.
    ipa: Running transaction test
    ipa: Transaction test succeeded.
    ipa: Running transaction
    ipa:   Running scriptlet: selinux-policy-targeted-38.1.86-1.el9.noarch         1/1
    ipa:   Running scriptlet: copy-jdk-configs-4.0-3.el9.0.1.noarch         1/1
    ipa:   Running scriptlet: java-17-openjdk-headless-1:17.0.21.1.2-2.2.el9.x86_6   1/1
    ipa:   Preparing        :         1/1
    ipa:   Installing       : javapackages-filesystem-6.4.0-1.el9.noarch       1/355
    ipa:   Upgrading        : libtalloc-2.4.4-1.el9.x86_64       2/355
    ipa:   Upgrading        : dbus-libs-1:1.12.20-10.el9.x86_64       3/355
    ipa:   Upgrading        : libtdb-1.4.15-1.el9.x86_64       4/355
    ipa:   Installing       : nspr-4.39.0-5.el9_8.x86_64       5/355
    ipa:   Installing       : python3-setuptools-53.0.0-15.el9.noarch       6/355
    ipa:   Installing       : nss-util-3.124.0-5.el9_8.x86_64       7/355
    ipa:   Upgrading        : libldb-4.24.5-2.el9.x86_64       8/355
    ipa:   Installing       : libXrender-0.9.10-17.el9_9.1.x86_64       9/355
    ipa:   Installing       : tomcat-servlet-4.0-api-1:9.0.123-1.el9_9.noarch     10/355
    ipa:   Running scriptlet: tomcat-servlet-4.0-api-1:9.0.123-1.el9_9.noarch     10/355
    ipa:   Installing       : python3-pyasn1-0.6.4-1.el9_9.4.noarch      11/355
    ipa:   Installing       : pki-jackson-core-2.21.6-1.el9_9.1.noarch      12/355
    ipa:   Installing       : libicu-67.1-10.el9_6.x86_64      13/355
    ipa:   Installing       : jaxb-api-2.3.3-5.el9.0.1.noarch      14/355
    ipa:   Installing       : jboss-logging-3.4.1-9.el9.0.1.noarch      15/355
    ipa:   Installing       : pki-jackson-annotations-2.21-1.el9_8.noarch      16/355
    ipa:   Installing       : pki-jackson-databind-2.21.6-1.el9_9.1.noarch      17/355
    ipa:   Installing       : slf4j-1.7.30-16.el9.noarch      18/355
    ipa:   Upgrading        : libsss_idmap-2.9.9-3.el9.x86_64      19/355
    ipa:   Installing       : libXi-1.7.10-8.el9_8.3.x86_64      20/355
    ipa:   Installing       : apr-1.7.0-12.el9_3.x86_64      21/355
    ipa:   Installing       : alsa-lib-1.2.16.1-1.el9.x86_64      22/355
    ipa:   Installing       : python3-dns-2.6.1-3.el9.noarch      23/355
    ipa:   Installing       : libpng-2:1.6.37-17.el9.x86_64      24/355
    ipa:   Installing       : slf4j-jdk14-1.7.30-16.el9.noarch      25/355
    ipa:   Installing       : jboss-jaxrs-2.0-api-1.0.0-16.el9.0.1.noarch      26/355
    ipa:   Installing       : python3-pyasn1-modules-0.6.4-1.el9_9.4.noarch      27/355
    ipa:   Installing       : jakarta-activation-1.2.2-8.el9.noarch      28/355
    ipa:   Installing       : javapackages-tools-6.4.0-1.el9.noarch      29/355
    ipa:   Upgrading        : libsss_nss_idmap-2.9.9-3.el9.x86_64      30/355
    ipa:   Upgrading        : audit-libs-3.1.5-9.el9.x86_64      31/355
    ipa:   Upgrading        : policycoreutils-3.6-9.el9.x86_64      32/355
    ipa:   Running scriptlet: policycoreutils-3.6-9.el9.x86_64      32/355
    ipa:   Upgrading        : selinux-policy-38.1.86-1.el9.noarch      33/355
    ipa:   Running scriptlet: selinux-policy-38.1.86-1.el9.noarch      33/355
    ipa:   Running scriptlet: selinux-policy-targeted-38.1.86-1.el9.noarch      34/355
    ipa:   Upgrading        : selinux-policy-targeted-38.1.86-1.el9.noarch      34/355
    ipa:   Running scriptlet: selinux-policy-targeted-38.1.86-1.el9.noarch      34/355
    ipa:   Installing       : libogg-2:1.3.4-6.el9.x86_64      35/355
    ipa:   Installing       : libvorbis-1:1.3.7-5.el9.x86_64      36/355
    ipa:   Installing       : libXfixes-5.0.3-16.el9.x86_64      37/355
    ipa:   Installing       : ipa-client-common-4.13.4-1.el9_9.2.noarch      38/355
    ipa:   Installing       : bind-license-32:9.16.50-12.el9_9.1.noarch      39/355
    ipa:   Installing       : augeas-libs-1.14.1-3.el9.x86_64      40/355
    ipa:   Installing       : atk-2.36.0-5.el9.x86_64      41/355
    ipa:   Running scriptlet: samba-common-4.24.5-2.el9.noarch      42/355
    ipa:   Installing       : samba-common-4.24.5-2.el9.noarch      42/355
    ipa:   Running scriptlet: samba-common-4.24.5-2.el9.noarch      42/355
    ipa:   Installing       : samba-core-libs-4.24.5-2.el9.x86_64      43/355
    ipa:   Installing       : samba-ndr-libs-4.24.5-2.el9.x86_64      44/355
    ipa:   Installing       : python3-sssdconfig-2.9.9-3.el9.noarch      45/355
    ipa:   Installing       : protobuf-c-1.3.3-13.el9.x86_64      46/355
    ipa:   Installing       : python3-augeas-0.5.0-25.el9.noarch      47/355
    ipa:   Installing       : pki-jackson-module-jaxb-annotations-2.21.6-1.el9    48/355
    ipa:   Installing       : libXtst-1.2.3-16.el9_8.1.x86_64      49/355
    ipa:   Installing       : pki-jackson-jaxrs-providers-2.21.6-1.el9_8.noarc    50/355
    ipa:   Installing       : pki-jackson-jaxrs-json-provider-2.21.6-1.el9_8.n    51/355
    ipa:   Installing       : python3-distro-1.5.0-7.el9.noarch      52/355
    ipa:   Installing       : python3-netaddr-0.10.1-3.el9.noarch      53/355
    ipa:   Installing       : dbus-tools-1:1.12.20-10.el9.x86_64      54/355
    ipa:   Installing       : oddjob-0.34.7-7.el9.x86_64      55/355
    ipa:   Running scriptlet: oddjob-0.34.7-7.el9.x86_64      55/355
    ipa:   Installing       : apache-commons-codec-1.15-10.el9.noarch      56/355
    ipa:   Installing       : apache-commons-io-1:2.8.0-12.el9.noarch      57/355
    ipa:   Installing       : apache-commons-lang3-3.12.0-10.el9.noarch      58/355
    ipa:   Installing       : httpcomponents-core-4.4.13-11.el9.noarch      59/355
    ipa:   Installing       : jakarta-annotations-1.3.5-16.el9.noarch      60/355
    ipa:   Installing       : tomcat-el-3.0-api-1:9.0.123-1.el9_9.noarch      61/355
    ipa:   Running scriptlet: tomcat-el-3.0-api-1:9.0.123-1.el9_9.noarch      61/355
    ipa:   Upgrading        : libsss_sudo-2.9.9-3.el9.x86_64      62/355
    ipa:   Installing       : python3-qrcode-8.0-2.el9.noarch      63/355
    ipa:   Installing       : python3-pyusb-1.0.2-13.el9.noarch      64/355
    ipa:   Installing       : python3-psutil-5.8.0-12.el9.x86_64      65/355
    ipa:   Installing       : python3-libsemanage-3.6-5.el9_6.x86_64      66/355
    ipa:   Installing       : python3-argcomplete-1.12.0-5.el9.0.1.noarch      67/355
    ipa:   Installing       : pixman-0.40.0-6.el9_3.x86_64      68/355
    ipa:   Installing       : opus-1.3.1-10.el9.x86_64      69/355
    ipa:   Installing       : libxslt-1.1.34-16.el9.x86_64      70/355
    ipa:   Installing       : python3-lxml-4.6.5-3.el9_8.1.x86_64      71/355
    ipa:   Installing       : libwayland-client-1.21.0-1.el9.x86_64      72/355
    ipa:   Installing       : libuv-1:1.42.0-2.el9_4.x86_64      73/355
    ipa:   Installing       : libstemmer-0-18.585svn.el9.x86_64      74/355
    ipa:   Installing       : libmaxminddb-1.5.2-4.el9.x86_64      75/355
    ipa:   Installing       : libjpeg-turbo-2.0.90-7.el9.x86_64      76/355
    ipa:   Installing       : libXcomposite-0.4.5-7.el9.x86_64      77/355
    ipa:   Running scriptlet: httpd-filesystem-2.4.62-13.el9_8.9.noarch      78/355
    ipa:   Installing       : httpd-filesystem-2.4.62-13.el9_8.9.noarch      78/355
    ipa:   Installing       : fstrm-0.6.1-3.el9.x86_64      79/355
    ipa:   Installing       : fribidi-1.0.10-6.el9.2.x86_64      80/355
    ipa:   Installing       : python3-ply-3.11-14.el9.0.1.noarch      81/355
    ipa:   Installing       : python3-idna-2.10-8.el9_8.noarch      82/355
    ipa:   Installing       : polkit-libs-0.117-16.el9.x86_64      83/355
    ipa:   Running scriptlet: polkit-0.117-16.el9.x86_64      84/355
    ipa:   Installing       : polkit-0.117-16.el9.x86_64      84/355
    ipa:   Running scriptlet: polkit-0.117-16.el9.x86_64      84/355
    ipa:   Installing       : polkit-pkla-compat-0.1-21.el9.x86_64      85/355
    ipa:   Installing       : libusbx-1.0.30-1.el9_8.x86_64      86/355
    ipa:   Installing       : libsss_autofs-2.9.9-3.el9.x86_64      87/355
    ipa:   Installing       : libproxy-0.4.15-35.el9.x86_64      88/355
    ipa:   Installing       : libipa_hbac-2.9.9-3.el9.x86_64      89/355
    ipa:   Running scriptlet: chrony-4.8-1.el9.x86_64      90/355
    ipa:   Installing       : chrony-4.8-1.el9.x86_64      90/355
    ipa:   Running scriptlet: chrony-4.8-1.el9.x86_64      90/355
    ipa: Created symlink /etc/systemd/system/multi-user.target.wants/chronyd.service → /usr/lib/systemd/system/chronyd.service.
    ipa:
    ipa:   Installing       : python3-libipa_hbac-2.9.9-3.el9.x86_64      91/355
    ipa:   Installing       : libgusb-0.3.8-2.el9.x86_64      92/355
    ipa:   Running scriptlet: rtkit-0.11-29.el9.x86_64      93/355
    ipa:   Installing       : rtkit-0.11-29.el9.x86_64      93/355
    ipa:   Running scriptlet: rtkit-0.11-29.el9.x86_64      93/355
    ipa: Created symlink /etc/systemd/system/graphical.target.wants/rtkit-daemon.service → /usr/lib/systemd/system/rtkit-daemon.service.
    ipa:
    ipa:   Installing       : python3-pycparser-2.20-6.el9.noarch      94/355
    ipa:   Installing       : python3-cffi-1.14.5-5.el9.x86_64      95/355
    ipa:   Installing       : python3-bind-32:9.16.50-12.el9_9.1.noarch      96/355
    ipa:   Installing       : libwayland-cursor-1.21.0-1.el9.x86_64      97/355
    ipa:   Installing       : python3-yubico-1.3.3-7.el9.noarch      98/355
    ipa:   Installing       : tomcat-jsp-2.3-api-1:9.0.123-1.el9_9.noarch      99/355
    ipa:   Running scriptlet: tomcat-jsp-2.3-api-1:9.0.123-1.el9_9.noarch      99/355
    ipa:   Installing       : oddjob-mkhomedir-0.34.7-7.el9.x86_64     100/355
    ipa:   Running scriptlet: oddjob-mkhomedir-0.34.7-7.el9.x86_64     100/355
    ipa:   Installing       : pki-resteasy-jackson2-provider-3.0.26-20.el9_9.1   101/355
    ipa:   Installing       : at-spi2-core-2.40.3-1.el9.x86_64     102/355
    ipa:   Installing       : at-spi2-atk-2.38.0-4.el9.x86_64     103/355
    ipa:   Installing       : bind-dnssec-doc-32:9.16.50-12.el9_9.1.noarch     104/355
    ipa:   Installing       : libXcursor-1.2.0-7.el9.x86_64     105/355
    ipa:   Installing       : libXdamage-1.1.5-7.el9.x86_64     106/355
    ipa:   Installing       : flac-libs-1.3.3-10.el9_2.1.x86_64     107/355
    ipa:   Installing       : python3-audit-3.1.5-9.el9.x86_64     108/355
    ipa:   Installing       : xml-commons-resolver-1.2-42.el9.noarch     109/355
    ipa:   Installing       : python3-kdcproxy-1.1.0-1.el9.noarch     110/355
    ipa:   Installing       : webkit2gtk3-jsc-2.54.3-1.el9_9.x86_64     111/355
    ipa:   Installing       : libproxy-webkitgtk4-0.4.15-35.el9.x86_64     112/355
    ipa:   Installing       : libXrandr-1.5.2-8.el9.x86_64     113/355
    ipa:   Installing       : nss-softokn-freebl-3.124.0-5.el9_8.x86_64     114/355
    ipa:   Installing       : nss-softokn-3.124.0-5.el9_8.x86_64     115/355
    ipa:   Installing       : nss-3.124.0-5.el9_8.x86_64     116/355
    ipa:   Running scriptlet: nss-3.124.0-5.el9_8.x86_64     116/355
    ipa:   Installing       : nss-sysinit-3.124.0-5.el9_8.x86_64     117/355
    ipa:   Installing       : nss-tools-3.124.0-5.el9_8.x86_64     118/355
    ipa:   Installing       : python3-setools-4.4.4-1.el9.x86_64     119/355
    ipa:   Installing       : apache-commons-cli-1.4-20.el9.noarch     120/355
    ipa:   Installing       : apache-commons-logging-1.2-33.el9.noarch     121/355
    ipa:   Installing       : apache-commons-net-3.6-17.el9.noarch     122/355
    ipa:   Installing       : xml-commons-apis-1.4.01-39.el9.noarch     123/355
    ipa:   Upgrading        : openssl-libs-1:3.5.10-1.el9_9.x86_64     124/355
    ipa:   Upgrading        : openssl-fips-provider-1:3.5.10-1.el9_9.x86_64     125/355
    ipa:   Upgrading        : krb5-libs-1.21.1-10.el9_9.2.x86_64     126/355
    ipa:   Upgrading        : openldap-2.6.13-1.el9.x86_64     127/355
    ipa:   Installing       : python3-ldap-3.4.7-1.el9.x86_64     128/355
    ipa:   Installing       : libtirpc-1.3.3-9.el9.x86_64     129/355
    ipa:   Installing       : python3-cryptography-36.0.1-5.el9_6.x86_64     130/355
    ipa:   Upgrading        : openssl-1:3.5.10-1.el9_9.x86_64     131/355
    ipa:   Installing       : openldap-clients-2.6.13-1.el9.x86_64     132/355
    ipa:   Upgrading        : libcurl-7.76.1-44.el9_9.1.x86_64     133/355
    ipa:   Installing       : cyrus-sasl-gssapi-2.1.27-22.el9_7.x86_64     134/355
    ipa:   Installing       : bind-libs-32:9.16.50-12.el9_9.1.x86_64     135/355
    ipa:   Installing       : bind-utils-32:9.16.50-12.el9_9.1.x86_64     136/355
    ipa:   Running scriptlet: softhsm-2.6.1-11.el9.x86_64     137/355
    ipa: Creating group 'ods' with GID 992.
    ipa: Creating user 'ods' (opendnssec daemon account) with UID 992 and GID 992.
    ipa:
    ipa:   Installing       : softhsm-2.6.1-11.el9.x86_64     137/355
    ipa:   Running scriptlet: softhsm-2.6.1-11.el9.x86_64     137/355
    ipa:   Upgrading        : libsss_certmap-2.9.9-3.el9.x86_64     138/355
    ipa:   Installing       : libnfsidmap-1:2.5.4-45.el9.x86_64     139/355
    ipa:   Installing       : krb5-pkinit-1.21.1-10.el9_9.2.x86_64     140/355
    ipa:   Installing       : bind-dnssec-utils-32:9.16.50-12.el9_9.1.x86_64     141/355
    ipa:   Installing       : certmonger-0.79.21-1.el9.x86_64     142/355
    ipa:   Running scriptlet: certmonger-0.79.21-1.el9.x86_64     142/355
    ipa:   Installing       : python3-jwcrypto-1.6.1-1.el9_9.noarch     143/355
    ipa:   Installing       : cups-libs-1:2.3.3op2-42.el9_9.x86_64     144/355
    ipa:   Installing       : libkadm5-1.21.1-10.el9_9.2.x86_64     145/355
    ipa:   Running scriptlet: opencryptoki-libs-3.27.0-1.el9.x86_64     146/355
    ipa:   Installing       : opencryptoki-libs-3.27.0-1.el9.x86_64     146/355
    ipa:   Installing       : openssl-pkcs11-0.4.11-9.el9.x86_64     147/355
    ipa:   Installing       : opencryptoki-ccatok-3.27.0-1.el9.x86_64     148/355
    ipa:   Running scriptlet: opencryptoki-3.27.0-1.el9.x86_64     149/355
    ipa:   Installing       : opencryptoki-3.27.0-1.el9.x86_64     149/355
    ipa:   Running scriptlet: opencryptoki-3.27.0-1.el9.x86_64     149/355
    ipa:   Installing       : krb5-workstation-1.21.1-10.el9_9.2.x86_64     150/355
    ipa:   Installing       : sssd-nfs-idmap-2.9.9-3.el9.x86_64     151/355
    ipa:   Upgrading        : curl-7.76.1-44.el9_9.1.x86_64     152/355
    ipa:   Installing       : openssl-perl-1:3.5.10-1.el9_9.x86_64     153/355
    ipa:   Installing       : autofs-1:5.1.7-68.el9.x86_64     154/355
    ipa:   Running scriptlet: autofs-1:5.1.7-68.el9.x86_64     154/355
    ipa:   Running scriptlet: rpcbind-1.2.6-7.el9_8.1.x86_64     155/355
    ipa:   Installing       : rpcbind-1.2.6-7.el9_8.1.x86_64     155/355
    ipa:   Running scriptlet: rpcbind-1.2.6-7.el9_8.1.x86_64     155/355
    ipa: Created symlink /etc/systemd/system/multi-user.target.wants/rpcbind.service → /usr/lib/systemd/system/rpcbind.service.
    ipa: Created symlink /etc/systemd/system/sockets.target.wants/rpcbind.socket → /usr/lib/systemd/system/rpcbind.socket.
    ipa:
    ipa:   Installing       : libnsl2-2.0.0-1.el9.0.1.x86_64     156/355
    ipa:   Installing       : 389-ds-base-libs-2.9.0-6.el9_9.x86_64     157/355
    ipa:   Installing       : cyrus-sasl-plain-2.1.27-22.el9_7.x86_64     158/355
    ipa:   Installing       : cyrus-sasl-md5-2.1.27-22.el9_7.x86_64     159/355
    ipa:   Upgrading        : sssd-client-2.9.9-3.el9.x86_64     160/355
    ipa:   Running scriptlet: sssd-client-2.9.9-3.el9.x86_64     160/355
    ipa:   Running scriptlet: sssd-common-2.9.9-3.el9.x86_64     161/355
    ipa:   Upgrading        : sssd-common-2.9.9-3.el9.x86_64     161/355
    ipa:   Running scriptlet: sssd-common-2.9.9-3.el9.x86_64     161/355
    ipa:   Installing       : sssd-dbus-2.9.9-3.el9.x86_64     162/355
    ipa:   Running scriptlet: sssd-dbus-2.9.9-3.el9.x86_64     162/355
    ipa:   Installing       : sssd-krb5-common-2.9.9-3.el9.x86_64     163/355
    ipa:   Installing       : sssd-krb5-2.9.9-3.el9.x86_64     164/355
    ipa:   Installing       : python3-sss-2.9.9-3.el9.x86_64     165/355
    ipa:   Installing       : sssd-tools-2.9.9-3.el9.x86_64     166/355
    ipa:   Installing       : sssd-common-pac-2.9.9-3.el9.x86_64     167/355
    ipa:   Installing       : sssd-passkey-2.9.9-3.el9.x86_64     168/355
    ipa:   Installing       : tomcat-native-1:1.3.10-1.el9.x86_64     169/355
    ipa:   Installing       : apr-util-bdb-1.6.1-23.el9_8.1.x86_64     170/355
    ipa:   Installing       : apr-util-openssl-1.6.1-23.el9_8.1.x86_64     171/355
    ipa:   Installing       : apr-util-1.6.1-23.el9_8.1.x86_64     172/355
    ipa:   Installing       : httpd-tools-2.4.62-13.el9_8.9.x86_64     173/355
    ipa:   Installing       : ldns-1.7.1-13.el9.x86_64     174/355
    ipa:   Installing       : libjose-14-1.el9.x86_64     175/355
    ipa:   Installing       : sssd-idp-2.9.9-3.el9.x86_64     176/355
    ipa:   Installing       : sscg-4.0.3-2.el9.x86_64     177/355
    ipa:   Running scriptlet: xml-common-0.6.3-58.el9.noarch     178/355
    ipa:   Installing       : xml-common-0.6.3-58.el9.noarch     178/355
    ipa:   Installing       : xkeyboard-config-2.33-2.el9.0.1.noarch     179/355
    ipa:   Installing       : libxkbcommon-1.0.3-4.el9.x86_64     180/355
    ipa:   Installing       : webrtc-audio-processing-0.3.1-8.el9.0.1.x86_64     181/355
    ipa:   Installing       : tzdata-java-2026f-1.el9_8.noarch     182/355
    ipa:   Installing       : sqlite-3.34.1-11.el9_8.x86_64     183/355
    ipa:   Running scriptlet: opendnssec-2.1.10-4.el9.x86_64     184/355
    ipa:   Installing       : opendnssec-2.1.10-4.el9.x86_64     184/355
    ipa:   Running scriptlet: opendnssec-2.1.10-4.el9.x86_64     184/355
    ipa: Slot 0 has a free/uninitialized token.
    ipa: The token has been initialized and is reassigned to slot 88885153
    ipa: *WARNING* This will erase all data in the database; are you sure? [y/N] Database setup successfully.
    ipa:
    ipa:   Installing       : sound-theme-freedesktop-0.8-17.el9.0.1.noarch     185/355
    ipa:   Running scriptlet: sound-theme-freedesktop-0.8-17.el9.0.1.noarch     185/355
    ipa:   Installing       : rocky-logos-ipa-90.17-1.el9.noarch     186/355
    ipa:   Installing       : rocky-logos-httpd-90.17-1.el9.noarch     187/355
    ipa:   Installing       : python3-pytz-2021.1-5.el9.noarch     188/355
    ipa:   Installing       : python3-babel-2.9.1-2.el9.noarch     189/355
    ipa:   Installing       : python3-netifaces-0.10.6-15.el9.x86_64     190/355
    ipa:   Installing       : python3-markupsafe-1.1.1-12.el9.x86_64     191/355
    ipa:   Installing       : python3-jinja2-2.11.3-8.el9_5.noarch     192/355
    ipa:   Installing       : publicsuffix-list-20210518-3.el9.noarch     193/355
    ipa:   Installing       : httpcomponents-client-4.5.13-7.el9.noarch     194/355
    ipa:   Installing       : open-sans-fonts-1.10-16.el9.noarch     195/355
    ipa:   Installing       : lua-posix-35.0-8.el9.x86_64     196/355
    ipa:   Installing       : lua-5.4.4-4.el9.x86_64     197/355
    ipa:   Installing       : copy-jdk-configs-4.0-3.el9.0.1.noarch     198/355
    ipa:   Installing       : libwebp-1.2.0-8.el9.x86_64     199/355
    ipa:   Installing       : libwayland-egl-1.21.0-1.el9.x86_64     200/355
    ipa:   Installing       : libsbc-1.4-10.el9.x86_64     201/355
    ipa:   Installing       : libldac-2.0.2.3-10.el9.x86_64     202/355
    ipa:   Installing       : libfontenc-1.1.3-17.el9_9.1.x86_64     203/355
    ipa:   Installing       : libepoxy-1.5.5-4.el9.x86_64     204/355
    ipa:   Installing       : libdb-utils-5.3.28-57.el9_6.x86_64     205/355
    ipa:   Installing       : libasyncns-0.8-22.el9.x86_64     206/355
    ipa:   Installing       : libXinerama-1.1.4-10.el9.x86_64     207/355
    ipa:   Installing       : lcms2-2.12-3.el9.x86_64     208/355
    ipa:   Installing       : colord-libs-1.4.5-6.el9_6.x86_64     209/355
    ipa:   Installing       : jbigkit-libs-2.1-23.el9.x86_64     210/355
    ipa:   Installing       : libtiff-4.4.0-18.el9_8.1.x86_64     211/355
    ipa:   Installing       : ipa-healthcheck-core-0.19-1.el9.noarch     212/355
    ipa:   Installing       : hicolor-icon-theme-0.17-13.el9.noarch     213/355
    ipa:   Installing       : gstreamer1-1.22.12-3.el9_9.1.x86_64     214/355
    ipa:   Installing       : gsm-1.0.19-6.el9.x86_64     215/355
    ipa:   Installing       : libsndfile-1.0.31-10.el9.x86_64     216/355
    ipa:   Installing       : pulseaudio-libs-15.0-3.el9.x86_64     217/355
    ipa:   Installing       : libcanberra-0.30-27.el9.x86_64     218/355
    ipa:   Running scriptlet: libcanberra-0.30-27.el9.x86_64     218/355
    ipa:   Installing       : fontawesome-fonts-1:4.7.0-13.el9.noarch     219/355
    ipa:   Installing       : fftw-libs-single-3.3.8-14.el9.x86_64     220/355
    ipa:   Installing       : fdk-aac-free-2.0.0-8.el9.x86_64     221/355
    ipa:   Installing       : dconf-0.40.0-6.el9.x86_64     222/355
    ipa:   Running scriptlet: dconf-0.40.0-6.el9.x86_64     222/355
    ipa:   Installing       : checkpolicy-3.6-1.el9.x86_64     223/355
    ipa:   Installing       : python3-policycoreutils-3.6-9.el9.noarch     224/355
    ipa:   Installing       : policycoreutils-python-utils-3.6-9.el9.noarch     225/355
    ipa:   Running scriptlet: bind-32:9.16.50-12.el9_9.1.x86_64     226/355
    ipa:   Installing       : bind-32:9.16.50-12.el9_9.1.x86_64     226/355
    ipa:   Running scriptlet: bind-32:9.16.50-12.el9_9.1.x86_64     226/355
    ipa:   Installing       : bind-dyndb-ldap-11.11-4.el9.x86_64     227/355
    ipa:   Running scriptlet: bind-dyndb-ldap-11.11-4.el9.x86_64     227/355
    ipa:   Running scriptlet: ipa-selinux-4.13.4-1.el9_9.2.noarch     228/355
    ipa:   Installing       : ipa-selinux-4.13.4-1.el9_9.2.noarch     228/355
    ipa:   Running scriptlet: ipa-selinux-4.13.4-1.el9_9.2.noarch     228/355
    ipa:   Installing       : ipa-common-4.13.4-1.el9_9.2.noarch     229/355
    ipa:   Installing       : adwaita-cursor-theme-40.1.1-3.el9.noarch     230/355
    ipa:   Installing       : adwaita-icon-theme-40.1.1-3.el9.noarch     231/355
    ipa:   Installing       : abattis-cantarell-fonts-0.301-4.el9.noarch     232/355
    ipa:   Installing       : words-3.0-39.el9.0.1.noarch     233/355
    ipa:   Installing       : shared-mime-info-2.1-5.el9.x86_64     234/355
    ipa:   Running scriptlet: shared-mime-info-2.1-5.el9.x86_64     234/355
    ipa:   Installing       : gdk-pixbuf2-2.42.6-6.el9_7.1.x86_64     235/355
    ipa:   Installing       : gdk-pixbuf2-modules-2.42.6-6.el9_7.1.x86_64     236/355
    ipa:   Installing       : gtk-update-icon-cache-3.24.31-11.el9.x86_64     237/355
    ipa:   Installing       : quota-nls-1:4.09-4.el9.noarch     238/355
    ipa:   Installing       : quota-1:4.09-4.el9.x86_64     239/355
    ipa:   Installing       : python3-sss-murmur-2.9.9-3.el9.x86_64     240/355
    ipa:   Installing       : python3-pyyaml-5.4.1-6.el9.x86_64     241/355
    ipa:   Installing       : python3-pysocks-1.7.1-12.el9.0.1.noarch     242/355
    ipa:   Installing       : python3-urllib3-1.26.5-8.el9_8.2.noarch     243/355
    ipa:   Installing       : python3-decorator-4.4.2-6.el9.0.1.noarch     244/355
    ipa:   Installing       : python3-gssapi-1.6.9-5.el9.x86_64     245/355
    ipa:   Installing       : python3-chardet-4.0.0-5.el9.noarch     246/355
    ipa:   Installing       : python3-requests-2.25.1-10.el9_6.noarch     247/355
    ipa:   Installing       : python3-idm-pki-11.7.1-2.el9_8.noarch     248/355
    ipa:   Installing       : idm-pki-base-11.7.1-2.el9_8.noarch     249/355
    ipa:   Running scriptlet: idm-pki-base-11.7.1-2.el9_8.noarch     249/355
    ipa:   Installing       : python3-ipalib-4.13.4-1.el9_9.2.noarch     250/355
    ipa:   Installing       : python3-ipaclient-4.13.4-1.el9_9.2.noarch     251/355
    ipa:   Installing       : mailcap-2.1.49-5.el9.0.2.noarch     252/355
    ipa:   Installing       : httpd-core-2.4.62-13.el9_8.9.x86_64     253/355
    ipa:   Installing       : mod_auth_gssapi-1.6.3-7.el9.x86_64     254/355
    ipa:   Installing       : mod_lookup_identity-1.0.0-15.el9.x86_64     255/355
    ipa:   Installing       : mod_lua-2.4.62-13.el9_8.9.x86_64     256/355
    ipa:   Installing       : mod_http2-2.0.26-7.el9_9.1.x86_64     257/355
    ipa:   Installing       : httpd-2.4.62-13.el9_8.9.x86_64     258/355
    ipa:   Running scriptlet: httpd-2.4.62-13.el9_8.9.x86_64     258/355
    ipa:   Installing       : ipa-server-common-4.13.4-1.el9_9.2.noarch     259/355
    ipa:   Installing       : python3-ipaserver-4.13.4-1.el9_9.2.noarch     260/355
    ipa:   Installing       : mod_session-2.4.62-13.el9_8.9.x86_64     261/355
    ipa:   Installing       : mod_ssl-1:2.4.62-13.el9_8.9.x86_64     262/355
    ipa:   Installing       : python3-mod_wsgi-4.7.1-12.el9_6.x86_64     263/355
    ipa:   Installing       : lksctp-tools-1.0.19-3.el9_4.x86_64     264/355
    ipa:   Installing       : java-17-openjdk-headless-1:17.0.21.1.2-2.2.el9.x   265/355
    ipa:   Running scriptlet: java-17-openjdk-headless-1:17.0.21.1.2-2.2.el9.x   265/355
    ipa:   Installing       : idm-jss-5.7.0-1.el9.x86_64     266/355
    ipa:   Installing       : idm-ldapjdk-5.6.0-1.el9.noarch     267/355
    ipa:   Installing       : ecj-1:4.20-17.el9.noarch     268/355
    ipa:   Installing       : tomcat-lib-1:9.0.123-1.el9_9.noarch     269/355
    ipa:   Installing       : idm-jss-tomcat-5.7.0-1.el9.x86_64     270/355
    ipa:   Installing       : jdeparser-2.0.3-12.el9.noarch     271/355
    ipa:   Installing       : jboss-logging-tools-2.2.1-7.el9.noarch     272/355
    ipa:   Installing       : pki-resteasy-core-3.0.26-20.el9_9.1.noarch     273/355
    ipa:   Installing       : pki-resteasy-client-3.0.26-20.el9_9.1.noarch     274/355
    ipa:   Installing       : idm-pki-java-11.7.1-2.el9_8.noarch     275/355
    ipa:   Installing       : idm-pki-tools-11.7.1-2.el9_8.x86_64     276/355
    ipa:   Installing       : pki-resteasy-servlet-initializer-3.0.26-20.el9_9   277/355
    ipa:   Running scriptlet: libwbclient-4.24.5-2.el9.x86_64     278/355
    ipa:   Installing       : libwbclient-4.24.5-2.el9.x86_64     278/355
    ipa:   Installing       : samba-client-libs-4.24.5-2.el9.x86_64     279/355
    ipa:   Installing       : sssd-ipa-2.9.9-3.el9.x86_64     280/355
    ipa:   Installing       : libev-4.33-6.el9.x86_64     281/355
    ipa:   Installing       : libverto-libev-0.3.2-3.el9.x86_64     282/355
    ipa:   Installing       : gssproxy-0.8.4-7.el9.x86_64     283/355
    ipa:   Running scriptlet: gssproxy-0.8.4-7.el9.x86_64     283/355
    ipa:   Running scriptlet: nfs-utils-1:2.5.4-45.el9.x86_64     284/355
    ipa:   Installing       : nfs-utils-1:2.5.4-45.el9.x86_64     284/355
    ipa:   Running scriptlet: nfs-utils-1:2.5.4-45.el9.x86_64     284/355
    ipa:   Installing       : ipa-client-4.13.4-1.el9_9.2.x86_64     285/355
    ipa:   Running scriptlet: ipa-client-4.13.4-1.el9_9.2.x86_64     285/355
    ipa:   Installing       : krb5-server-1.21.1-10.el9_9.2.x86_64     286/355
    ipa:   Running scriptlet: krb5-server-1.21.1-10.el9_9.2.x86_64     286/355
    ipa:   Installing       : json-glib-1.6.6-1.el9_9.1.x86_64     287/355
    ipa:   Installing       : graphite2-1.3.14-9.el9.x86_64     288/355
    ipa:   Installing       : harfbuzz-2.7.4-10.el9.x86_64     289/355
    ipa:   Installing       : freetype-2.10.4-10.el9_5.x86_64     290/355
    ipa:   Installing       : fontconfig-2.14.0-2.el9_1.x86_64     291/355
    ipa:   Running scriptlet: fontconfig-2.14.0-2.el9_1.x86_64     291/355
    ipa:   Installing       : cairo-1.17.4-7.el9.x86_64     292/355
    ipa:   Installing       : cairo-gobject-1.17.4-7.el9.x86_64     293/355
    ipa:   Installing       : libXft-2.3.3-8.el9.x86_64     294/355
    ipa:   Installing       : pango-1.48.7-4.el9.x86_64     295/355
    ipa:   Installing       : mkfontscale-1.2.1-3.el9.x86_64     296/355
    ipa:   Installing       : ttmkfdir-3.0.9-65.el9.x86_64     297/355
    ipa:   Installing       : xorg-x11-fonts-Type1-7.5-33.el9.noarch     298/355
    ipa:   Running scriptlet: xorg-x11-fonts-Type1-7.5-33.el9.noarch     298/355
    ipa:   Installing       : bluez-libs-5.87+1.git30db66dc971b-1.el9_8.x86_64   299/355
    ipa:   Installing       : pipewire-1.4.11-1.1.el9_9.x86_64     300/355
    ipa:   Running scriptlet: pipewire-1.4.11-1.1.el9_9.x86_64     300/355
    ipa: Created symlink /etc/systemd/user/sockets.target.wants/pipewire.socket → /usr/lib/systemd/user/pipewire.socket.
    ipa:
    ipa:   Installing       : pipewire-libs-1.4.11-1.1.el9_9.x86_64     301/355
    ipa:   Installing       : wireplumber-0.5.12-1.el9.x86_64     302/355
    ipa:   Installing       : wireplumber-libs-0.5.12-1.el9.x86_64     303/355
    ipa:   Installing       : pipewire-jack-audio-connection-kit-1.4.11-1.1.el   304/355
    ipa:   Installing       : pipewire-jack-audio-connection-kit-libs-1.4.11-1   305/355
    ipa:   Installing       : bash-completion-1:2.11-5.el9.noarch     306/355
    ipa:   Installing       : 389-ds-base-2.9.0-6.el9_9.x86_64     307/355
    ipa:   Running scriptlet: 389-ds-base-2.9.0-6.el9_9.x86_64     307/355
    ipa:   Installing       : python3-lib389-2.9.0-6.el9_9.noarch     308/355
    ipa:   Installing       : slapi-nis-0.60.0-5.el9_3.x86_64     309/355
    ipa:   Installing       : adobe-source-code-pro-fonts-2.030.1.050-12.el9.1   310/355
    ipa:   Installing       : gsettings-desktop-schemas-40.0-8.el9_7.x86_64     311/355
    ipa:   Installing       : glib-networking-2.68.3-3.el9_9.1.x86_64     312/355
    ipa:   Installing       : libsoup-2.72.0-17.el9_9.6.x86_64     313/355
    ipa:   Installing       : tracker-3.1.2-3.el9_1.x86_64     314/355
    ipa:   Running scriptlet: tracker-3.1.2-3.el9_1.x86_64     314/355
    ipa:   Installing       : libtracker-sparql-3.1.2-3.el9_1.x86_64     315/355
    ipa:   Installing       : libcanberra-gtk3-0.30-27.el9.x86_64     316/355
    ipa:   Installing       : gtk3-3.24.31-11.el9.x86_64     317/355
    ipa:   Installing       : java-17-openjdk-1:17.0.21.1.2-2.2.el9.x86_64     318/355
    ipa:   Running scriptlet: java-17-openjdk-1:17.0.21.1.2-2.2.el9.x86_64     318/355
    ipa:   Installing       : java-17-openjdk-devel-1:17.0.21.1.2-2.2.el9.x86_   319/355
    ipa:   Running scriptlet: java-17-openjdk-devel-1:17.0.21.1.2-2.2.el9.x86_   319/355
    ipa:   Running scriptlet: tomcat-1:9.0.123-1.el9_9.noarch     320/355
    ipa:   Installing       : tomcat-1:9.0.123-1.el9_9.noarch     320/355
    ipa:   Running scriptlet: tomcat-1:9.0.123-1.el9_9.noarch     320/355
    ipa:   Running scriptlet: idm-pki-server-11.7.1-2.el9_8.noarch     321/355
    ipa: usermod: no changes
    ipa:
    ipa:   Installing       : idm-pki-server-11.7.1-2.el9_8.noarch     321/355
    ipa:   Running scriptlet: idm-pki-server-11.7.1-2.el9_8.noarch     321/355
    ipa:   Installing       : idm-pki-acme-11.7.1-2.el9_8.noarch     322/355
    ipa:   Installing       : idm-pki-ca-11.7.1-2.el9_8.noarch     323/355
    ipa:   Installing       : idm-pki-kra-11.7.1-2.el9_8.noarch     324/355
    ipa:   Running scriptlet: ipa-server-4.13.4-1.el9_9.2.x86_64     325/355
    ipa:   Installing       : ipa-server-4.13.4-1.el9_9.2.x86_64     325/355
    ipa:   Running scriptlet: ipa-server-4.13.4-1.el9_9.2.x86_64     325/355
    ipa: Creating group 'kdcproxy' with GID 990.
    ipa: Creating user 'kdcproxy' (IPA KDC Proxy User) with UID 990 and GID990.
    ipa: Creating group 'ipaapi' with GID 989.
    ipa: Creating user 'ipaapi' (IPA API User) with UID 989 and GID 989.
    ipa:
    ipa:   Installing       : ipa-server-dns-4.13.4-1.el9_9.2.noarch     326/355
    ipa:   Running scriptlet: ipa-server-dns-4.13.4-1.el9_9.2.noarch     326/355
    ipa:   Installing       : pipewire-alsa-1.4.11-1.1.el9_9.x86_64     327/355
    ipa:   Installing       : pipewire-pulseaudio-1.4.11-1.1.el9_9.x86_64     328/355
    ipa:   Running scriptlet: pipewire-pulseaudio-1.4.11-1.1.el9_9.x86_64     328/355
    ipa: Created symlink /etc/systemd/user/sockets.target.wants/pipewire-pulse.socket → /usr/lib/systemd/user/pipewire-pulse.socket.
    ipa:
    ipa:   Upgrading        : sssd-kcm-2.9.9-3.el9.x86_64     329/355
    ipa:   Running scriptlet: sssd-kcm-2.9.9-3.el9.x86_64     329/355
    ipa:   Upgrading        : audit-3.1.5-9.el9.x86_64     330/355
    ipa:   Running scriptlet: audit-3.1.5-9.el9.x86_64     330/355
    ipa: Warning: The unit file, source configuration file or drop-ins of auditd.service changed on disk. Run 'systemctl daemon-reload' to reload units.
    ipa:
    ipa:   Upgrading        : openssl-devel-1:3.5.10-1.el9_9.x86_64     331/355
    ipa:   Running scriptlet: sssd-kcm-2.9.8-4.el9_8.1.x86_64     332/355
    ipa:   Cleanup          : sssd-kcm-2.9.8-4.el9_8.1.x86_64     332/355
    ipa:   Running scriptlet: sssd-kcm-2.9.8-4.el9_8.1.x86_64     332/355
    ipa:   Running scriptlet: sssd-common-2.9.8-4.el9_8.1.x86_64     333/355
    ipa:   Cleanup          : sssd-common-2.9.8-4.el9_8.1.x86_64     333/355
    ipa:   Running scriptlet: sssd-common-2.9.8-4.el9_8.1.x86_64     333/355
    ipa:   Cleanup          : openssl-1:3.5.8-1.el9_8.x86_64     334/355
    ipa:   Running scriptlet: sssd-client-2.9.8-4.el9_8.1.x86_64     335/355
    ipa:   Cleanup          : sssd-client-2.9.8-4.el9_8.1.x86_64     335/355
    ipa:   Cleanup          : libldb-4.23.5-11.el9_8.x86_64     336/355
    ipa:   Running scriptlet: audit-3.1.5-8.el9.x86_64     337/355
    ipa:   Cleanup          : audit-3.1.5-8.el9.x86_64     337/355
    ipa:   Cleanup          : openssl-devel-1:3.5.8-1.el9_8.x86_64     338/355
    ipa:   Running scriptlet: selinux-policy-38.1.75-2.el9_8.noarch     339/355
    ipa:   Cleanup          : selinux-policy-38.1.75-2.el9_8.noarch     339/355
    ipa:   Running scriptlet: selinux-policy-38.1.75-2.el9_8.noarch     339/355
    ipa:   Cleanup          : libsss_certmap-2.9.8-4.el9_8.1.x86_64     340/355
    ipa:   Cleanup          : curl-7.76.1-40.el9_8.5.x86_64     341/355
    ipa:   Cleanup          : selinux-policy-targeted-38.1.75-2.el9_8.noarch     342/355
    ipa:   Running scriptlet: selinux-policy-targeted-38.1.75-2.el9_8.noarch     342/355
    ipa:   Cleanup          : libcurl-7.76.1-40.el9_8.5.x86_64     343/355
    ipa:   Cleanup          : krb5-libs-1.21.1-10.el9_8.x86_64     344/355
    ipa:   Cleanup          : openldap-2.6.8-4.el9.0.1.x86_64     345/355
    ipa:   Running scriptlet: policycoreutils-3.6-5.el9.x86_64     346/355
    ipa:   Cleanup          : policycoreutils-3.6-5.el9.x86_64     346/355
    ipa:   Cleanup          : openssl-fips-provider-1:3.5.8-1.el9_8.x86_64     347/355
    ipa:   Cleanup          : openssl-libs-1:3.5.8-1.el9_8.x86_64     348/355
    ipa:   Cleanup          : audit-libs-3.1.5-8.el9.x86_64     349/355
    ipa:   Cleanup          : libtalloc-2.4.3-1.el9.x86_64     350/355
    ipa:   Cleanup          : libtdb-1.4.14-1.el9.x86_64     351/355
    ipa:   Cleanup          : libsss_idmap-2.9.8-4.el9_8.1.x86_64     352/355
    ipa:   Cleanup          : libsss_nss_idmap-2.9.8-4.el9_8.1.x86_64     353/355
    ipa:   Cleanup          : libsss_sudo-2.9.8-4.el9_8.1.x86_64     354/355
    ipa:   Cleanup          : dbus-libs-1:1.12.20-8.el9.x86_64     355/355
    ipa:   Running scriptlet: selinux-policy-targeted-38.1.86-1.el9.noarch     355/355
    ipa:   Running scriptlet: nss-3.124.0-5.el9_8.x86_64     355/355
    ipa:   Running scriptlet: sssd-common-2.9.9-3.el9.x86_64     355/355
    ipa:   Running scriptlet: copy-jdk-configs-4.0-3.el9.0.1.noarch     355/355
    ipa:   Running scriptlet: dconf-0.40.0-6.el9.x86_64     355/355
    ipa:   Running scriptlet: ipa-selinux-4.13.4-1.el9_9.2.noarch     355/355
    ipa:   Running scriptlet: httpd-2.4.62-13.el9_8.9.x86_64     355/355
    ipa:   Running scriptlet: java-17-openjdk-headless-1:17.0.21.1.2-2.2.el9.x   355/355
    ipa:   Running scriptlet: fontconfig-2.14.0-2.el9_1.x86_64     355/355
    ipa:   Running scriptlet: wireplumber-0.5.12-1.el9.x86_64     355/355
    ipa: Created symlink /etc/systemd/user/pipewire-session-manager.service→ /usr/lib/systemd/user/wireplumber.service.
    ipa: Created symlink /etc/systemd/user/pipewire.service.wants/wireplumber.service → /usr/lib/systemd/user/wireplumber.service.
    ipa:
    ipa:   Running scriptlet: java-17-openjdk-1:17.0.21.1.2-2.2.el9.x86_64     355/355
    ipa:   Running scriptlet: java-17-openjdk-devel-1:17.0.21.1.2-2.2.el9.x86_   355/355
    ipa:   Running scriptlet: ipa-server-4.13.4-1.el9_9.2.x86_64     355/355
    ipa:   Running scriptlet: dbus-libs-1:1.12.20-8.el9.x86_64     355/355
    ipa: Creating group 'pipewire' with GID 988.
    ipa: Creating user 'pipewire' (PipeWire System Daemon) with UID 988 andGID 988.
    ipa:
    ipa:   Verifying        : tomcat-native-1:1.3.10-1.el9.x86_64       1/355
    ipa:   Verifying        : adobe-source-code-pro-fonts-2.030.1.050-12.el9.1     2/355
    ipa:   Verifying        : autofs-1:5.1.7-68.el9.x86_64       3/355
    ipa:   Verifying        : bash-completion-1:2.11-5.el9.noarch       4/355
    ipa:   Verifying        : bluez-libs-5.87+1.git30db66dc971b-1.el9_8.x86_64     5/355
    ipa:   Verifying        : chrony-4.8-1.el9.x86_64       6/355
    ipa:   Verifying        : cups-libs-1:2.3.3op2-42.el9_9.x86_64       7/355
    ipa:   Verifying        : cyrus-sasl-gssapi-2.1.27-22.el9_7.x86_64       8/355
    ipa:   Verifying        : cyrus-sasl-plain-2.1.27-22.el9_7.x86_64       9/355
    ipa:   Verifying        : dbus-tools-1:1.12.20-10.el9.x86_64      10/355
    ipa:   Verifying        : freetype-2.10.4-10.el9_5.x86_64      11/355
    ipa:   Verifying        : glib-networking-2.68.3-3.el9_9.1.x86_64      12/355
    ipa:   Verifying        : graphite2-1.3.14-9.el9.x86_64      13/355
    ipa:   Verifying        : gsettings-desktop-schemas-40.0-8.el9_7.x86_64      14/355
    ipa:   Verifying        : gssproxy-0.8.4-7.el9.x86_64      15/355
    ipa:   Verifying        : harfbuzz-2.7.4-10.el9.x86_64      16/355
    ipa:   Verifying        : json-glib-1.6.6-1.el9_9.1.x86_64      17/355
    ipa:   Verifying        : krb5-pkinit-1.21.1-10.el9_9.2.x86_64      18/355
    ipa:   Verifying        : krb5-server-1.21.1-10.el9_9.2.x86_64      19/355
    ipa:   Verifying        : krb5-workstation-1.21.1-10.el9_9.2.x86_64      20/355
    ipa:   Verifying        : libev-4.33-6.el9.x86_64      21/355
    ipa:   Verifying        : libgusb-0.3.8-2.el9.x86_64      22/355
    ipa:   Verifying        : libicu-67.1-10.el9_6.x86_64      23/355
    ipa:   Verifying        : libipa_hbac-2.9.9-3.el9.x86_64      24/355
    ipa:   Verifying        : libkadm5-1.21.1-10.el9_9.2.x86_64      25/355
    ipa:   Verifying        : libnfsidmap-1:2.5.4-45.el9.x86_64      26/355
    ipa:   Verifying        : libpng-2:1.6.37-17.el9.x86_64      27/355
    ipa:   Verifying        : libproxy-0.4.15-35.el9.x86_64      28/355
    ipa:   Verifying        : libsss_autofs-2.9.9-3.el9.x86_64      29/355
    ipa:   Verifying        : libtirpc-1.3.3-9.el9.x86_64      30/355
    ipa:   Verifying        : libusbx-1.0.30-1.el9_8.x86_64      31/355
    ipa:   Verifying        : libverto-libev-0.3.2-3.el9.x86_64      32/355
    ipa:   Verifying        : libwbclient-4.24.5-2.el9.x86_64      33/355
    ipa:   Verifying        : lksctp-tools-1.0.19-3.el9_4.x86_64      34/355
    ipa:   Verifying        : mailcap-2.1.49-5.el9.0.2.noarch      35/355
    ipa:   Verifying        : nfs-utils-1:2.5.4-45.el9.x86_64      36/355
    ipa:   Verifying        : opencryptoki-3.27.0-1.el9.x86_64      37/355
    ipa:   Verifying        : opencryptoki-ccatok-3.27.0-1.el9.x86_64      38/355
    ipa:   Verifying        : opencryptoki-libs-3.27.0-1.el9.x86_64      39/355
    ipa:   Verifying        : openldap-clients-2.6.13-1.el9.x86_64      40/355
    ipa:   Verifying        : openssl-pkcs11-0.4.11-9.el9.x86_64      41/355
    ipa:   Verifying        : polkit-0.117-16.el9.x86_64      42/355
    ipa:   Verifying        : polkit-libs-0.117-16.el9.x86_64      43/355
    ipa:   Verifying        : polkit-pkla-compat-0.1-21.el9.x86_64      44/355
    ipa:   Verifying        : protobuf-c-1.3.3-13.el9.x86_64      45/355
    ipa:   Verifying        : python3-cffi-1.14.5-5.el9.x86_64      46/355
    ipa:   Verifying        : python3-chardet-4.0.0-5.el9.noarch      47/355
    ipa:   Verifying        : python3-cryptography-36.0.1-5.el9_6.x86_64      48/355
    ipa:   Verifying        : python3-decorator-4.4.2-6.el9.0.1.noarch      49/355
    ipa:   Verifying        : python3-dns-2.6.1-3.el9.noarch      50/355
    ipa:   Verifying        : python3-idna-2.10-8.el9_8.noarch      51/355
    ipa:   Verifying        : python3-libipa_hbac-2.9.9-3.el9.x86_64      52/355
    ipa:   Verifying        : python3-ply-3.11-14.el9.0.1.noarch      53/355
    ipa:   Verifying        : python3-pycparser-2.20-6.el9.noarch      54/355
    ipa:   Verifying        : python3-pysocks-1.7.1-12.el9.0.1.noarch      55/355
    ipa:   Verifying        : python3-pyyaml-5.4.1-6.el9.x86_64      56/355
    ipa:   Verifying        : python3-requests-2.25.1-10.el9_6.noarch      57/355
    ipa:   Verifying        : python3-setools-4.4.4-1.el9.x86_64      58/355
    ipa:   Verifying        : python3-setuptools-53.0.0-15.el9.noarch      59/355
    ipa:   Verifying        : python3-sss-2.9.9-3.el9.x86_64      60/355
    ipa:   Verifying        : python3-sss-murmur-2.9.9-3.el9.x86_64      61/355
    ipa:   Verifying        : python3-sssdconfig-2.9.9-3.el9.noarch      62/355
    ipa:   Verifying        : python3-urllib3-1.26.5-8.el9_8.2.noarch      63/355
    ipa:   Verifying        : quota-1:4.09-4.el9.x86_64      64/355
    ipa:   Verifying        : quota-nls-1:4.09-4.el9.noarch      65/355
    ipa:   Verifying        : rpcbind-1.2.6-7.el9_8.1.x86_64      66/355
    ipa:   Verifying        : samba-client-libs-4.24.5-2.el9.x86_64      67/355
    ipa:   Verifying        : samba-common-4.24.5-2.el9.noarch      68/355
    ipa:   Verifying        : samba-core-libs-4.24.5-2.el9.x86_64      69/355
    ipa:   Verifying        : samba-ndr-libs-4.24.5-2.el9.x86_64      70/355
    ipa:   Verifying        : shared-mime-info-2.1-5.el9.x86_64      71/355
    ipa:   Verifying        : sssd-common-pac-2.9.9-3.el9.x86_64      72/355
    ipa:   Verifying        : sssd-dbus-2.9.9-3.el9.x86_64      73/355
    ipa:   Verifying        : sssd-ipa-2.9.9-3.el9.x86_64      74/355
    ipa:   Verifying        : sssd-krb5-2.9.9-3.el9.x86_64      75/355
    ipa:   Verifying        : sssd-krb5-common-2.9.9-3.el9.x86_64      76/355
    ipa:   Verifying        : sssd-nfs-idmap-2.9.9-3.el9.x86_64      77/355
    ipa:   Verifying        : sssd-passkey-2.9.9-3.el9.x86_64      78/355
    ipa:   Verifying        : sssd-tools-2.9.9-3.el9.x86_64      79/355
    ipa:   Verifying        : words-3.0-39.el9.0.1.noarch      80/355
    ipa:   Verifying        : 389-ds-base-2.9.0-6.el9_9.x86_64      81/355
    ipa:   Verifying        : 389-ds-base-libs-2.9.0-6.el9_9.x86_64      82/355
    ipa:   Verifying        : abattis-cantarell-fonts-0.301-4.el9.noarch      83/355
    ipa:   Verifying        : adwaita-cursor-theme-40.1.1-3.el9.noarch      84/355
    ipa:   Verifying        : adwaita-icon-theme-40.1.1-3.el9.noarch      85/355
    ipa:   Verifying        : alsa-lib-1.2.16.1-1.el9.x86_64      86/355
    ipa:   Verifying        : apache-commons-cli-1.4-20.el9.noarch      87/355
    ipa:   Verifying        : apache-commons-codec-1.15-10.el9.noarch      88/355
    ipa:   Verifying        : apache-commons-io-1:2.8.0-12.el9.noarch      89/355
    ipa:   Verifying        : apache-commons-lang3-3.12.0-10.el9.noarch      90/355
    ipa:   Verifying        : apache-commons-logging-1.2-33.el9.noarch      91/355
    ipa:   Verifying        : apache-commons-net-3.6-17.el9.noarch      92/355
    ipa:   Verifying        : apr-1.7.0-12.el9_3.x86_64      93/355
    ipa:   Verifying        : apr-util-1.6.1-23.el9_8.1.x86_64      94/355
    ipa:   Verifying        : apr-util-bdb-1.6.1-23.el9_8.1.x86_64      95/355
    ipa:   Verifying        : apr-util-openssl-1.6.1-23.el9_8.1.x86_64      96/355
    ipa:   Verifying        : at-spi2-atk-2.38.0-4.el9.x86_64      97/355
    ipa:   Verifying        : at-spi2-core-2.40.3-1.el9.x86_64      98/355
    ipa:   Verifying        : atk-2.36.0-5.el9.x86_64      99/355
    ipa:   Verifying        : augeas-libs-1.14.1-3.el9.x86_64     100/355
    ipa:   Verifying        : bind-32:9.16.50-12.el9_9.1.x86_64     101/355
    ipa:   Verifying        : bind-dnssec-doc-32:9.16.50-12.el9_9.1.noarch     102/355
    ipa:   Verifying        : bind-dnssec-utils-32:9.16.50-12.el9_9.1.x86_64     103/355
    ipa:   Verifying        : bind-dyndb-ldap-11.11-4.el9.x86_64     104/355
    ipa:   Verifying        : bind-libs-32:9.16.50-12.el9_9.1.x86_64     105/355
    ipa:   Verifying        : bind-license-32:9.16.50-12.el9_9.1.noarch     106/355
    ipa:   Verifying        : bind-utils-32:9.16.50-12.el9_9.1.x86_64     107/355
    ipa:   Verifying        : cairo-1.17.4-7.el9.x86_64     108/355
    ipa:   Verifying        : cairo-gobject-1.17.4-7.el9.x86_64     109/355
    ipa:   Verifying        : certmonger-0.79.21-1.el9.x86_64     110/355
    ipa:   Verifying        : checkpolicy-3.6-1.el9.x86_64     111/355
    ipa:   Verifying        : colord-libs-1.4.5-6.el9_6.x86_64     112/355
    ipa:   Verifying        : copy-jdk-configs-4.0-3.el9.0.1.noarch     113/355
    ipa:   Verifying        : cyrus-sasl-md5-2.1.27-22.el9_7.x86_64     114/355
    ipa:   Verifying        : dconf-0.40.0-6.el9.x86_64     115/355
    ipa:   Verifying        : ecj-1:4.20-17.el9.noarch     116/355
    ipa:   Verifying        : fdk-aac-free-2.0.0-8.el9.x86_64     117/355
    ipa:   Verifying        : fftw-libs-single-3.3.8-14.el9.x86_64     118/355
    ipa:   Verifying        : flac-libs-1.3.3-10.el9_2.1.x86_64     119/355
    ipa:   Verifying        : fontawesome-fonts-1:4.7.0-13.el9.noarch     120/355
    ipa:   Verifying        : fontconfig-2.14.0-2.el9_1.x86_64     121/355
    ipa:   Verifying        : fribidi-1.0.10-6.el9.2.x86_64     122/355
    ipa:   Verifying        : fstrm-0.6.1-3.el9.x86_64     123/355
    ipa:   Verifying        : gdk-pixbuf2-2.42.6-6.el9_7.1.x86_64     124/355
    ipa:   Verifying        : gdk-pixbuf2-modules-2.42.6-6.el9_7.1.x86_64     125/355
    ipa:   Verifying        : gsm-1.0.19-6.el9.x86_64     126/355
    ipa:   Verifying        : gstreamer1-1.22.12-3.el9_9.1.x86_64     127/355
    ipa:   Verifying        : gtk-update-icon-cache-3.24.31-11.el9.x86_64     128/355
    ipa:   Verifying        : gtk3-3.24.31-11.el9.x86_64     129/355
    ipa:   Verifying        : hicolor-icon-theme-0.17-13.el9.noarch     130/355
    ipa:   Verifying        : httpcomponents-client-4.5.13-7.el9.noarch     131/355
    ipa:   Verifying        : httpcomponents-core-4.4.13-11.el9.noarch     132/355
    ipa:   Verifying        : httpd-2.4.62-13.el9_8.9.x86_64     133/355
    ipa:   Verifying        : httpd-core-2.4.62-13.el9_8.9.x86_64     134/355
    ipa:   Verifying        : httpd-filesystem-2.4.62-13.el9_8.9.noarch     135/355
    ipa:   Verifying        : httpd-tools-2.4.62-13.el9_8.9.x86_64     136/355
    ipa:   Verifying        : idm-jss-5.7.0-1.el9.x86_64     137/355
    ipa:   Verifying        : idm-jss-tomcat-5.7.0-1.el9.x86_64     138/355
    ipa:   Verifying        : idm-ldapjdk-5.6.0-1.el9.noarch     139/355
    ipa:   Verifying        : idm-pki-acme-11.7.1-2.el9_8.noarch     140/355
    ipa:   Verifying        : idm-pki-base-11.7.1-2.el9_8.noarch     141/355
    ipa:   Verifying        : idm-pki-ca-11.7.1-2.el9_8.noarch     142/355
    ipa:   Verifying        : idm-pki-java-11.7.1-2.el9_8.noarch     143/355
    ipa:   Verifying        : idm-pki-kra-11.7.1-2.el9_8.noarch     144/355
    ipa:   Verifying        : idm-pki-server-11.7.1-2.el9_8.noarch     145/355
    ipa:   Verifying        : idm-pki-tools-11.7.1-2.el9_8.x86_64     146/355
    ipa:   Verifying        : ipa-client-4.13.4-1.el9_9.2.x86_64     147/355
    ipa:   Verifying        : ipa-client-common-4.13.4-1.el9_9.2.noarch     148/355
    ipa:   Verifying        : ipa-common-4.13.4-1.el9_9.2.noarch     149/355
    ipa:   Verifying        : ipa-healthcheck-core-0.19-1.el9.noarch     150/355
    ipa:   Verifying        : ipa-selinux-4.13.4-1.el9_9.2.noarch     151/355
    ipa:   Verifying        : ipa-server-4.13.4-1.el9_9.2.x86_64     152/355
    ipa:   Verifying        : ipa-server-common-4.13.4-1.el9_9.2.noarch     153/355
    ipa:   Verifying        : ipa-server-dns-4.13.4-1.el9_9.2.noarch     154/355
    ipa:   Verifying        : jakarta-activation-1.2.2-8.el9.noarch     155/355
    ipa:   Verifying        : jakarta-annotations-1.3.5-16.el9.noarch     156/355
    ipa:   Verifying        : java-17-openjdk-1:17.0.21.1.2-2.2.el9.x86_64     157/355
    ipa:   Verifying        : java-17-openjdk-devel-1:17.0.21.1.2-2.2.el9.x86_   158/355
    ipa:   Verifying        : java-17-openjdk-headless-1:17.0.21.1.2-2.2.el9.x   159/355
    ipa:   Verifying        : javapackages-filesystem-6.4.0-1.el9.noarch     160/355
    ipa:   Verifying        : javapackages-tools-6.4.0-1.el9.noarch     161/355
    ipa:   Verifying        : jaxb-api-2.3.3-5.el9.0.1.noarch     162/355
    ipa:   Verifying        : jbigkit-libs-2.1-23.el9.x86_64     163/355
    ipa:   Verifying        : jboss-jaxrs-2.0-api-1.0.0-16.el9.0.1.noarch     164/355
    ipa:   Verifying        : jboss-logging-3.4.1-9.el9.0.1.noarch     165/355
    ipa:   Verifying        : jboss-logging-tools-2.2.1-7.el9.noarch     166/355
    ipa:   Verifying        : jdeparser-2.0.3-12.el9.noarch     167/355
    ipa:   Verifying        : lcms2-2.12-3.el9.x86_64     168/355
    ipa:   Verifying        : ldns-1.7.1-13.el9.x86_64     169/355
    ipa:   Verifying        : libXcomposite-0.4.5-7.el9.x86_64     170/355
    ipa:   Verifying        : libXcursor-1.2.0-7.el9.x86_64     171/355
    ipa:   Verifying        : libXdamage-1.1.5-7.el9.x86_64     172/355
    ipa:   Verifying        : libXfixes-5.0.3-16.el9.x86_64     173/355
    ipa:   Verifying        : libXft-2.3.3-8.el9.x86_64     174/355
    ipa:   Verifying        : libXi-1.7.10-8.el9_8.3.x86_64     175/355
    ipa:   Verifying        : libXinerama-1.1.4-10.el9.x86_64     176/355
    ipa:   Verifying        : libXrandr-1.5.2-8.el9.x86_64     177/355
    ipa:   Verifying        : libXrender-0.9.10-17.el9_9.1.x86_64     178/355
    ipa:   Verifying        : libXtst-1.2.3-16.el9_8.1.x86_64     179/355
    ipa:   Verifying        : libasyncns-0.8-22.el9.x86_64     180/355
    ipa:   Verifying        : libcanberra-0.30-27.el9.x86_64     181/355
    ipa:   Verifying        : libcanberra-gtk3-0.30-27.el9.x86_64     182/355
    ipa:   Verifying        : libdb-utils-5.3.28-57.el9_6.x86_64     183/355
    ipa:   Verifying        : libepoxy-1.5.5-4.el9.x86_64     184/355
    ipa:   Verifying        : libfontenc-1.1.3-17.el9_9.1.x86_64     185/355
    ipa:   Verifying        : libjose-14-1.el9.x86_64     186/355
    ipa:   Verifying        : libjpeg-turbo-2.0.90-7.el9.x86_64     187/355
    ipa:   Verifying        : libldac-2.0.2.3-10.el9.x86_64     188/355
    ipa:   Verifying        : libmaxminddb-1.5.2-4.el9.x86_64     189/355
    ipa:   Verifying        : libnsl2-2.0.0-1.el9.0.1.x86_64     190/355
    ipa:   Verifying        : libogg-2:1.3.4-6.el9.x86_64     191/355
    ipa:   Verifying        : libproxy-webkitgtk4-0.4.15-35.el9.x86_64     192/355
    ipa:   Verifying        : libsbc-1.4-10.el9.x86_64     193/355
    ipa:   Verifying        : libsndfile-1.0.31-10.el9.x86_64     194/355
    ipa:   Verifying        : libsoup-2.72.0-17.el9_9.6.x86_64     195/355
    ipa:   Verifying        : libstemmer-0-18.585svn.el9.x86_64     196/355
    ipa:   Verifying        : libtiff-4.4.0-18.el9_8.1.x86_64     197/355
    ipa:   Verifying        : libtracker-sparql-3.1.2-3.el9_1.x86_64     198/355
    ipa:   Verifying        : libuv-1:1.42.0-2.el9_4.x86_64     199/355
    ipa:   Verifying        : libvorbis-1:1.3.7-5.el9.x86_64     200/355
    ipa:   Verifying        : libwayland-client-1.21.0-1.el9.x86_64     201/355
    ipa:   Verifying        : libwayland-cursor-1.21.0-1.el9.x86_64     202/355
    ipa:   Verifying        : libwayland-egl-1.21.0-1.el9.x86_64     203/355
    ipa:   Verifying        : libwebp-1.2.0-8.el9.x86_64     204/355
    ipa:   Verifying        : libxkbcommon-1.0.3-4.el9.x86_64     205/355
    ipa:   Verifying        : libxslt-1.1.34-16.el9.x86_64     206/355
    ipa:   Verifying        : lua-5.4.4-4.el9.x86_64     207/355
    ipa:   Verifying        : lua-posix-35.0-8.el9.x86_64     208/355
    ipa:   Verifying        : mkfontscale-1.2.1-3.el9.x86_64     209/355
    ipa:   Verifying        : mod_auth_gssapi-1.6.3-7.el9.x86_64     210/355
    ipa:   Verifying        : mod_http2-2.0.26-7.el9_9.1.x86_64     211/355
    ipa:   Verifying        : mod_lookup_identity-1.0.0-15.el9.x86_64     212/355
    ipa:   Verifying        : mod_lua-2.4.62-13.el9_8.9.x86_64     213/355
    ipa:   Verifying        : mod_session-2.4.62-13.el9_8.9.x86_64     214/355
    ipa:   Verifying        : mod_ssl-1:2.4.62-13.el9_8.9.x86_64     215/355
    ipa:   Verifying        : nspr-4.39.0-5.el9_8.x86_64     216/355
    ipa:   Verifying        : nss-3.124.0-5.el9_8.x86_64     217/355
    ipa:   Verifying        : nss-softokn-3.124.0-5.el9_8.x86_64     218/355
    ipa:   Verifying        : nss-softokn-freebl-3.124.0-5.el9_8.x86_64     219/355
    ipa:   Verifying        : nss-sysinit-3.124.0-5.el9_8.x86_64     220/355
    ipa:   Verifying        : nss-tools-3.124.0-5.el9_8.x86_64     221/355
    ipa:   Verifying        : nss-util-3.124.0-5.el9_8.x86_64     222/355
    ipa:   Verifying        : oddjob-0.34.7-7.el9.x86_64     223/355
    ipa:   Verifying        : oddjob-mkhomedir-0.34.7-7.el9.x86_64     224/355
    ipa:   Verifying        : open-sans-fonts-1.10-16.el9.noarch     225/355
    ipa:   Verifying        : opendnssec-2.1.10-4.el9.x86_64     226/355
    ipa:   Verifying        : openssl-perl-1:3.5.10-1.el9_9.x86_64     227/355
    ipa:   Verifying        : opus-1.3.1-10.el9.x86_64     228/355
    ipa:   Verifying        : pango-1.48.7-4.el9.x86_64     229/355
    ipa:   Verifying        : pipewire-1.4.11-1.1.el9_9.x86_64     230/355
    ipa:   Verifying        : pipewire-alsa-1.4.11-1.1.el9_9.x86_64     231/355
    ipa:   Verifying        : pipewire-jack-audio-connection-kit-1.4.11-1.1.el   232/355
    ipa:   Verifying        : pipewire-jack-audio-connection-kit-libs-1.4.11-1   233/355
    ipa:   Verifying        : pipewire-libs-1.4.11-1.1.el9_9.x86_64     234/355
    ipa:   Verifying        : pipewire-pulseaudio-1.4.11-1.1.el9_9.x86_64     235/355
    ipa:   Verifying        : pixman-0.40.0-6.el9_3.x86_64     236/355
    ipa:   Verifying        : pki-jackson-annotations-2.21-1.el9_8.noarch     237/355
    ipa:   Verifying        : pki-jackson-core-2.21.6-1.el9_9.1.noarch     238/355
    ipa:   Verifying        : pki-jackson-databind-2.21.6-1.el9_9.1.noarch     239/355
    ipa:   Verifying        : pki-jackson-jaxrs-json-provider-2.21.6-1.el9_8.n   240/355
    ipa:   Verifying        : pki-jackson-jaxrs-providers-2.21.6-1.el9_8.noarc   241/355
    ipa:   Verifying        : pki-jackson-module-jaxb-annotations-2.21.6-1.el9   242/355
    ipa:   Verifying        : pki-resteasy-client-3.0.26-20.el9_9.1.noarch     243/355
    ipa:   Verifying        : pki-resteasy-core-3.0.26-20.el9_9.1.noarch     244/355
    ipa:   Verifying        : pki-resteasy-jackson2-provider-3.0.26-20.el9_9.1   245/355
    ipa:   Verifying        : pki-resteasy-servlet-initializer-3.0.26-20.el9_9   246/355
    ipa:   Verifying        : policycoreutils-python-utils-3.6-9.el9.noarch     247/355
    ipa:   Verifying        : publicsuffix-list-20210518-3.el9.noarch     248/355
    ipa:   Verifying        : pulseaudio-libs-15.0-3.el9.x86_64     249/355
    ipa:   Verifying        : python3-argcomplete-1.12.0-5.el9.0.1.noarch     250/355
    ipa:   Verifying        : python3-audit-3.1.5-9.el9.x86_64     251/355
    ipa:   Verifying        : python3-augeas-0.5.0-25.el9.noarch     252/355
    ipa:   Verifying        : python3-babel-2.9.1-2.el9.noarch     253/355
    ipa:   Verifying        : python3-bind-32:9.16.50-12.el9_9.1.noarch     254/355
    ipa:   Verifying        : python3-distro-1.5.0-7.el9.noarch     255/355
    ipa:   Verifying        : python3-gssapi-1.6.9-5.el9.x86_64     256/355
    ipa:   Verifying        : python3-idm-pki-11.7.1-2.el9_8.noarch     257/355
    ipa:   Verifying        : python3-ipaclient-4.13.4-1.el9_9.2.noarch     258/355
    ipa:   Verifying        : python3-ipalib-4.13.4-1.el9_9.2.noarch     259/355
    ipa:   Verifying        : python3-ipaserver-4.13.4-1.el9_9.2.noarch     260/355
    ipa:   Verifying        : python3-jinja2-2.11.3-8.el9_5.noarch     261/355
    ipa:   Verifying        : python3-jwcrypto-1.6.1-1.el9_9.noarch     262/355
    ipa:   Verifying        : python3-kdcproxy-1.1.0-1.el9.noarch     263/355
    ipa:   Verifying        : python3-ldap-3.4.7-1.el9.x86_64     264/355
    ipa:   Verifying        : python3-lib389-2.9.0-6.el9_9.noarch     265/355
    ipa:   Verifying        : python3-libsemanage-3.6-5.el9_6.x86_64     266/355
    ipa:   Verifying        : python3-lxml-4.6.5-3.el9_8.1.x86_64     267/355
    ipa:   Verifying        : python3-markupsafe-1.1.1-12.el9.x86_64     268/355
    ipa:   Verifying        : python3-mod_wsgi-4.7.1-12.el9_6.x86_64     269/355
    ipa:   Verifying        : python3-netaddr-0.10.1-3.el9.noarch     270/355
    ipa:   Verifying        : python3-netifaces-0.10.6-15.el9.x86_64     271/355
    ipa:   Verifying        : python3-policycoreutils-3.6-9.el9.noarch     272/355
    ipa:   Verifying        : python3-psutil-5.8.0-12.el9.x86_64     273/355
    ipa:   Verifying        : python3-pyasn1-0.6.4-1.el9_9.4.noarch     274/355
    ipa:   Verifying        : python3-pyasn1-modules-0.6.4-1.el9_9.4.noarch     275/355
    ipa:   Verifying        : python3-pytz-2021.1-5.el9.noarch     276/355
    ipa:   Verifying        : python3-pyusb-1.0.2-13.el9.noarch     277/355
    ipa:   Verifying        : python3-qrcode-8.0-2.el9.noarch     278/355
    ipa:   Verifying        : python3-yubico-1.3.3-7.el9.noarch     279/355
    ipa:   Verifying        : rocky-logos-httpd-90.17-1.el9.noarch     280/355
    ipa:   Verifying        : rocky-logos-ipa-90.17-1.el9.noarch     281/355
    ipa:   Verifying        : rtkit-0.11-29.el9.x86_64     282/355
    ipa:   Verifying        : slapi-nis-0.60.0-5.el9_3.x86_64     283/355
    ipa:   Verifying        : slf4j-1.7.30-16.el9.noarch     284/355
    ipa:   Verifying        : slf4j-jdk14-1.7.30-16.el9.noarch     285/355
    ipa:   Verifying        : softhsm-2.6.1-11.el9.x86_64     286/355
    ipa:   Verifying        : sound-theme-freedesktop-0.8-17.el9.0.1.noarch     287/355
    ipa:   Verifying        : sqlite-3.34.1-11.el9_8.x86_64     288/355
    ipa:   Verifying        : sscg-4.0.3-2.el9.x86_64     289/355
    ipa:   Verifying        : sssd-idp-2.9.9-3.el9.x86_64     290/355
    ipa:   Verifying        : tomcat-1:9.0.123-1.el9_9.noarch     291/355
    ipa:   Verifying        : tomcat-el-3.0-api-1:9.0.123-1.el9_9.noarch     292/355
    ipa:   Verifying        : tomcat-jsp-2.3-api-1:9.0.123-1.el9_9.noarch     293/355
    ipa:   Verifying        : tomcat-lib-1:9.0.123-1.el9_9.noarch     294/355
    ipa:   Verifying        : tomcat-servlet-4.0-api-1:9.0.123-1.el9_9.noarch    295/355
    ipa:   Verifying        : tracker-3.1.2-3.el9_1.x86_64     296/355
    ipa:   Verifying        : ttmkfdir-3.0.9-65.el9.x86_64     297/355
    ipa:   Verifying        : tzdata-java-2026f-1.el9_8.noarch     298/355
    ipa:   Verifying        : webkit2gtk3-jsc-2.54.3-1.el9_9.x86_64     299/355
    ipa:   Verifying        : webrtc-audio-processing-0.3.1-8.el9.0.1.x86_64     300/355
    ipa:   Verifying        : wireplumber-0.5.12-1.el9.x86_64     301/355
    ipa:   Verifying        : wireplumber-libs-0.5.12-1.el9.x86_64     302/355
    ipa:   Verifying        : xkeyboard-config-2.33-2.el9.0.1.noarch     303/355
    ipa:   Verifying        : xml-common-0.6.3-58.el9.noarch     304/355
    ipa:   Verifying        : xml-commons-apis-1.4.01-39.el9.noarch     305/355
    ipa:   Verifying        : xml-commons-resolver-1.2-42.el9.noarch     306/355
    ipa:   Verifying        : xorg-x11-fonts-Type1-7.5-33.el9.noarch     307/355
    ipa:   Verifying        : audit-3.1.5-9.el9.x86_64     308/355
    ipa:   Verifying        : audit-3.1.5-8.el9.x86_64     309/355
    ipa:   Verifying        : audit-libs-3.1.5-9.el9.x86_64     310/355
    ipa:   Verifying        : audit-libs-3.1.5-8.el9.x86_64     311/355
    ipa:   Verifying        : curl-7.76.1-44.el9_9.1.x86_64     312/355
    ipa:   Verifying        : curl-7.76.1-40.el9_8.5.x86_64     313/355
    ipa:   Verifying        : dbus-libs-1:1.12.20-10.el9.x86_64     314/355
    ipa:   Verifying        : dbus-libs-1:1.12.20-8.el9.x86_64     315/355
    ipa:   Verifying        : krb5-libs-1.21.1-10.el9_9.2.x86_64     316/355
    ipa:   Verifying        : krb5-libs-1.21.1-10.el9_8.x86_64     317/355
    ipa:   Verifying        : libcurl-7.76.1-44.el9_9.1.x86_64     318/355
    ipa:   Verifying        : libcurl-7.76.1-40.el9_8.5.x86_64     319/355
    ipa:   Verifying        : libldb-4.24.5-2.el9.x86_64     320/355
    ipa:   Verifying        : libldb-4.23.5-11.el9_8.x86_64     321/355
    ipa:   Verifying        : libsss_certmap-2.9.9-3.el9.x86_64     322/355
    ipa:   Verifying        : libsss_certmap-2.9.8-4.el9_8.1.x86_64     323/355
    ipa:   Verifying        : libsss_idmap-2.9.9-3.el9.x86_64     324/355
    ipa:   Verifying        : libsss_idmap-2.9.8-4.el9_8.1.x86_64     325/355
    ipa:   Verifying        : libsss_nss_idmap-2.9.9-3.el9.x86_64     326/355
    ipa:   Verifying        : libsss_nss_idmap-2.9.8-4.el9_8.1.x86_64     327/355
    ipa:   Verifying        : libsss_sudo-2.9.9-3.el9.x86_64     328/355
    ipa:   Verifying        : libsss_sudo-2.9.8-4.el9_8.1.x86_64     329/355
    ipa:   Verifying        : libtalloc-2.4.4-1.el9.x86_64     330/355
    ipa:   Verifying        : libtalloc-2.4.3-1.el9.x86_64     331/355
    ipa:   Verifying        : libtdb-1.4.15-1.el9.x86_64     332/355
    ipa:   Verifying        : libtdb-1.4.14-1.el9.x86_64     333/355
    ipa:   Verifying        : openldap-2.6.13-1.el9.x86_64     334/355
    ipa:   Verifying        : openldap-2.6.8-4.el9.0.1.x86_64     335/355
    ipa:   Verifying        : openssl-1:3.5.10-1.el9_9.x86_64     336/355
    ipa:   Verifying        : openssl-1:3.5.8-1.el9_8.x86_64     337/355
    ipa:   Verifying        : openssl-fips-provider-1:3.5.10-1.el9_9.x86_64     338/355
    ipa:   Verifying        : openssl-fips-provider-1:3.5.8-1.el9_8.x86_64     339/355
    ipa:   Verifying        : openssl-libs-1:3.5.10-1.el9_9.x86_64     340/355
    ipa:   Verifying        : openssl-libs-1:3.5.8-1.el9_8.x86_64     341/355
    ipa:   Verifying        : policycoreutils-3.6-9.el9.x86_64     342/355
    ipa:   Verifying        : policycoreutils-3.6-5.el9.x86_64     343/355
    ipa:   Verifying        : selinux-policy-38.1.86-1.el9.noarch     344/355
    ipa:   Verifying        : selinux-policy-38.1.75-2.el9_8.noarch     345/355
    ipa:   Verifying        : selinux-policy-targeted-38.1.86-1.el9.noarch     346/355
    ipa:   Verifying        : selinux-policy-targeted-38.1.75-2.el9_8.noarch     347/355
    ipa:   Verifying        : sssd-client-2.9.9-3.el9.x86_64     348/355
    ipa:   Verifying        : sssd-client-2.9.8-4.el9_8.1.x86_64     349/355
    ipa:   Verifying        : sssd-common-2.9.9-3.el9.x86_64     350/355
    ipa:   Verifying        : sssd-common-2.9.8-4.el9_8.1.x86_64     351/355
    ipa:   Verifying        : sssd-kcm-2.9.9-3.el9.x86_64     352/355
    ipa:   Verifying        : sssd-kcm-2.9.8-4.el9_8.1.x86_64     353/355
    ipa:   Verifying        : openssl-devel-1:3.5.10-1.el9_9.x86_64     354/355
    ipa:   Verifying        : openssl-devel-1:3.5.8-1.el9_8.x86_64     355/355
    ipa:
    ipa: Upgraded:
    ipa:   audit-3.1.5-9.el9.x86_64
    ipa:   audit-libs-3.1.5-9.el9.x86_64
    ipa:   curl-7.76.1-44.el9_9.1.x86_64
    ipa:   dbus-libs-1:1.12.20-10.el9.x86_64
    ipa:   krb5-libs-1.21.1-10.el9_9.2.x86_64
    ipa:   libcurl-7.76.1-44.el9_9.1.x86_64
    ipa:   libldb-4.24.5-2.el9.x86_64
    ipa:   libsss_certmap-2.9.9-3.el9.x86_64
    ipa:   libsss_idmap-2.9.9-3.el9.x86_64
    ipa:   libsss_nss_idmap-2.9.9-3.el9.x86_64
    ipa:   libsss_sudo-2.9.9-3.el9.x86_64
    ipa:   libtalloc-2.4.4-1.el9.x86_64
    ipa:   libtdb-1.4.15-1.el9.x86_64
    ipa:   openldap-2.6.13-1.el9.x86_64
    ipa:   openssl-1:3.5.10-1.el9_9.x86_64
    ipa:   openssl-devel-1:3.5.10-1.el9_9.x86_64
    ipa:   openssl-fips-provider-1:3.5.10-1.el9_9.x86_64
    ipa:   openssl-libs-1:3.5.10-1.el9_9.x86_64
    ipa:   policycoreutils-3.6-9.el9.x86_64
    ipa:   selinux-policy-38.1.86-1.el9.noarch
    ipa:   selinux-policy-targeted-38.1.86-1.el9.noarch
    ipa:   sssd-client-2.9.9-3.el9.x86_64
    ipa:   sssd-common-2.9.9-3.el9.x86_64
    ipa:   sssd-kcm-2.9.9-3.el9.x86_64
    ipa: Installed:
    ipa:   389-ds-base-2.9.0-6.el9_9.x86_64
    ipa:   389-ds-base-libs-2.9.0-6.el9_9.x86_64
    ipa:   abattis-cantarell-fonts-0.301-4.el9.noarch
    ipa:   adobe-source-code-pro-fonts-2.030.1.050-12.el9.1.noarch
    ipa:   adwaita-cursor-theme-40.1.1-3.el9.noarch
    ipa:   adwaita-icon-theme-40.1.1-3.el9.noarch
    ipa:   alsa-lib-1.2.16.1-1.el9.x86_64
    ipa:   apache-commons-cli-1.4-20.el9.noarch
    ipa:   apache-commons-codec-1.15-10.el9.noarch
    ipa:   apache-commons-io-1:2.8.0-12.el9.noarch
    ipa:   apache-commons-lang3-3.12.0-10.el9.noarch
    ipa:   apache-commons-logging-1.2-33.el9.noarch
    ipa:   apache-commons-net-3.6-17.el9.noarch
    ipa:   apr-1.7.0-12.el9_3.x86_64
    ipa:   apr-util-1.6.1-23.el9_8.1.x86_64
    ipa:   apr-util-bdb-1.6.1-23.el9_8.1.x86_64
    ipa:   apr-util-openssl-1.6.1-23.el9_8.1.x86_64
    ipa:   at-spi2-atk-2.38.0-4.el9.x86_64
    ipa:   at-spi2-core-2.40.3-1.el9.x86_64
    ipa:   atk-2.36.0-5.el9.x86_64
    ipa:   augeas-libs-1.14.1-3.el9.x86_64
    ipa:   autofs-1:5.1.7-68.el9.x86_64
    ipa:   bash-completion-1:2.11-5.el9.noarch
    ipa:   bind-32:9.16.50-12.el9_9.1.x86_64
    ipa:   bind-dnssec-doc-32:9.16.50-12.el9_9.1.noarch
    ipa:   bind-dnssec-utils-32:9.16.50-12.el9_9.1.x86_64
    ipa:   bind-dyndb-ldap-11.11-4.el9.x86_64
    ipa:   bind-libs-32:9.16.50-12.el9_9.1.x86_64
    ipa:   bind-license-32:9.16.50-12.el9_9.1.noarch
    ipa:   bind-utils-32:9.16.50-12.el9_9.1.x86_64
    ipa:   bluez-libs-5.87+1.git30db66dc971b-1.el9_8.x86_64
    ipa:   cairo-1.17.4-7.el9.x86_64
    ipa:   cairo-gobject-1.17.4-7.el9.x86_64
    ipa:   certmonger-0.79.21-1.el9.x86_64
    ipa:   checkpolicy-3.6-1.el9.x86_64
    ipa:   chrony-4.8-1.el9.x86_64
    ipa:   colord-libs-1.4.5-6.el9_6.x86_64
    ipa:   copy-jdk-configs-4.0-3.el9.0.1.noarch
    ipa:   cups-libs-1:2.3.3op2-42.el9_9.x86_64
    ipa:   cyrus-sasl-gssapi-2.1.27-22.el9_7.x86_64
    ipa:   cyrus-sasl-md5-2.1.27-22.el9_7.x86_64
    ipa:   cyrus-sasl-plain-2.1.27-22.el9_7.x86_64
    ipa:   dbus-tools-1:1.12.20-10.el9.x86_64
    ipa:   dconf-0.40.0-6.el9.x86_64
    ipa:   ecj-1:4.20-17.el9.noarch
    ipa:   fdk-aac-free-2.0.0-8.el9.x86_64
    ipa:   fftw-libs-single-3.3.8-14.el9.x86_64
    ipa:   flac-libs-1.3.3-10.el9_2.1.x86_64
    ipa:   fontawesome-fonts-1:4.7.0-13.el9.noarch
    ipa:   fontconfig-2.14.0-2.el9_1.x86_64
    ipa:   freetype-2.10.4-10.el9_5.x86_64
    ipa:   fribidi-1.0.10-6.el9.2.x86_64
    ipa:   fstrm-0.6.1-3.el9.x86_64
    ipa:   gdk-pixbuf2-2.42.6-6.el9_7.1.x86_64
    ipa:   gdk-pixbuf2-modules-2.42.6-6.el9_7.1.x86_64
    ipa:   glib-networking-2.68.3-3.el9_9.1.x86_64
    ipa:   graphite2-1.3.14-9.el9.x86_64
    ipa:   gsettings-desktop-schemas-40.0-8.el9_7.x86_64
    ipa:   gsm-1.0.19-6.el9.x86_64
    ipa:   gssproxy-0.8.4-7.el9.x86_64
    ipa:   gstreamer1-1.22.12-3.el9_9.1.x86_64
    ipa:   gtk-update-icon-cache-3.24.31-11.el9.x86_64
    ipa:   gtk3-3.24.31-11.el9.x86_64
    ipa:   harfbuzz-2.7.4-10.el9.x86_64
    ipa:   hicolor-icon-theme-0.17-13.el9.noarch
    ipa:   httpcomponents-client-4.5.13-7.el9.noarch
    ipa:   httpcomponents-core-4.4.13-11.el9.noarch
    ipa:   httpd-2.4.62-13.el9_8.9.x86_64
    ipa:   httpd-core-2.4.62-13.el9_8.9.x86_64
    ipa:   httpd-filesystem-2.4.62-13.el9_8.9.noarch
    ipa:   httpd-tools-2.4.62-13.el9_8.9.x86_64
    ipa:   idm-jss-5.7.0-1.el9.x86_64
    ipa:   idm-jss-tomcat-5.7.0-1.el9.x86_64
    ipa:   idm-ldapjdk-5.6.0-1.el9.noarch
    ipa:   idm-pki-acme-11.7.1-2.el9_8.noarch
    ipa:   idm-pki-base-11.7.1-2.el9_8.noarch
    ipa:   idm-pki-ca-11.7.1-2.el9_8.noarch
    ipa:   idm-pki-java-11.7.1-2.el9_8.noarch
    ipa:   idm-pki-kra-11.7.1-2.el9_8.noarch
    ipa:   idm-pki-server-11.7.1-2.el9_8.noarch
    ipa:   idm-pki-tools-11.7.1-2.el9_8.x86_64
    ipa:   ipa-client-4.13.4-1.el9_9.2.x86_64
    ipa:   ipa-client-common-4.13.4-1.el9_9.2.noarch
    ipa:   ipa-common-4.13.4-1.el9_9.2.noarch
    ipa:   ipa-healthcheck-core-0.19-1.el9.noarch
    ipa:   ipa-selinux-4.13.4-1.el9_9.2.noarch
    ipa:   ipa-server-4.13.4-1.el9_9.2.x86_64
    ipa:   ipa-server-common-4.13.4-1.el9_9.2.noarch
    ipa:   ipa-server-dns-4.13.4-1.el9_9.2.noarch
    ipa:   jakarta-activation-1.2.2-8.el9.noarch
    ipa:   jakarta-annotations-1.3.5-16.el9.noarch
    ipa:   java-17-openjdk-1:17.0.21.1.2-2.2.el9.x86_64
    ipa:   java-17-openjdk-devel-1:17.0.21.1.2-2.2.el9.x86_64
    ipa:   java-17-openjdk-headless-1:17.0.21.1.2-2.2.el9.x86_64
    ipa:   javapackages-filesystem-6.4.0-1.el9.noarch
    ipa:   javapackages-tools-6.4.0-1.el9.noarch
    ipa:   jaxb-api-2.3.3-5.el9.0.1.noarch
    ipa:   jbigkit-libs-2.1-23.el9.x86_64
    ipa:   jboss-jaxrs-2.0-api-1.0.0-16.el9.0.1.noarch
    ipa:   jboss-logging-3.4.1-9.el9.0.1.noarch
    ipa:   jboss-logging-tools-2.2.1-7.el9.noarch
    ipa:   jdeparser-2.0.3-12.el9.noarch
    ipa:   json-glib-1.6.6-1.el9_9.1.x86_64
    ipa:   krb5-pkinit-1.21.1-10.el9_9.2.x86_64
    ipa:   krb5-server-1.21.1-10.el9_9.2.x86_64
    ipa:   krb5-workstation-1.21.1-10.el9_9.2.x86_64
    ipa:   lcms2-2.12-3.el9.x86_64
    ipa:   ldns-1.7.1-13.el9.x86_64
    ipa:   libXcomposite-0.4.5-7.el9.x86_64
    ipa:   libXcursor-1.2.0-7.el9.x86_64
    ipa:   libXdamage-1.1.5-7.el9.x86_64
    ipa:   libXfixes-5.0.3-16.el9.x86_64
    ipa:   libXft-2.3.3-8.el9.x86_64
    ipa:   libXi-1.7.10-8.el9_8.3.x86_64
    ipa:   libXinerama-1.1.4-10.el9.x86_64
    ipa:   libXrandr-1.5.2-8.el9.x86_64
    ipa:   libXrender-0.9.10-17.el9_9.1.x86_64
    ipa:   libXtst-1.2.3-16.el9_8.1.x86_64
    ipa:   libasyncns-0.8-22.el9.x86_64
    ipa:   libcanberra-0.30-27.el9.x86_64
    ipa:   libcanberra-gtk3-0.30-27.el9.x86_64
    ipa:   libdb-utils-5.3.28-57.el9_6.x86_64
    ipa:   libepoxy-1.5.5-4.el9.x86_64
    ipa:   libev-4.33-6.el9.x86_64
    ipa:   libfontenc-1.1.3-17.el9_9.1.x86_64
    ipa:   libgusb-0.3.8-2.el9.x86_64
    ipa:   libicu-67.1-10.el9_6.x86_64
    ipa:   libipa_hbac-2.9.9-3.el9.x86_64
    ipa:   libjose-14-1.el9.x86_64
    ipa:   libjpeg-turbo-2.0.90-7.el9.x86_64
    ipa:   libkadm5-1.21.1-10.el9_9.2.x86_64
    ipa:   libldac-2.0.2.3-10.el9.x86_64
    ipa:   libmaxminddb-1.5.2-4.el9.x86_64
    ipa:   libnfsidmap-1:2.5.4-45.el9.x86_64
    ipa:   libnsl2-2.0.0-1.el9.0.1.x86_64
    ipa:   libogg-2:1.3.4-6.el9.x86_64
    ipa:   libpng-2:1.6.37-17.el9.x86_64
    ipa:   libproxy-0.4.15-35.el9.x86_64
    ipa:   libproxy-webkitgtk4-0.4.15-35.el9.x86_64
    ipa:   libsbc-1.4-10.el9.x86_64
    ipa:   libsndfile-1.0.31-10.el9.x86_64
    ipa:   libsoup-2.72.0-17.el9_9.6.x86_64
    ipa:   libsss_autofs-2.9.9-3.el9.x86_64
    ipa:   libstemmer-0-18.585svn.el9.x86_64
    ipa:   libtiff-4.4.0-18.el9_8.1.x86_64
    ipa:   libtirpc-1.3.3-9.el9.x86_64
    ipa:   libtracker-sparql-3.1.2-3.el9_1.x86_64
    ipa:   libusbx-1.0.30-1.el9_8.x86_64
    ipa:   libuv-1:1.42.0-2.el9_4.x86_64
    ipa:   libverto-libev-0.3.2-3.el9.x86_64
    ipa:   libvorbis-1:1.3.7-5.el9.x86_64
    ipa:   libwayland-client-1.21.0-1.el9.x86_64
    ipa:   libwayland-cursor-1.21.0-1.el9.x86_64
    ipa:   libwayland-egl-1.21.0-1.el9.x86_64
    ipa:   libwbclient-4.24.5-2.el9.x86_64
    ipa:   libwebp-1.2.0-8.el9.x86_64
    ipa:   libxkbcommon-1.0.3-4.el9.x86_64
    ipa:   libxslt-1.1.34-16.el9.x86_64
    ipa:   lksctp-tools-1.0.19-3.el9_4.x86_64
    ipa:   lua-5.4.4-4.el9.x86_64
    ipa:   lua-posix-35.0-8.el9.x86_64
    ipa:   mailcap-2.1.49-5.el9.0.2.noarch
    ipa:   mkfontscale-1.2.1-3.el9.x86_64
    ipa:   mod_auth_gssapi-1.6.3-7.el9.x86_64
    ipa:   mod_http2-2.0.26-7.el9_9.1.x86_64
    ipa:   mod_lookup_identity-1.0.0-15.el9.x86_64
    ipa:   mod_lua-2.4.62-13.el9_8.9.x86_64
    ipa:   mod_session-2.4.62-13.el9_8.9.x86_64
    ipa:   mod_ssl-1:2.4.62-13.el9_8.9.x86_64
    ipa:   nfs-utils-1:2.5.4-45.el9.x86_64
    ipa:   nspr-4.39.0-5.el9_8.x86_64
    ipa:   nss-3.124.0-5.el9_8.x86_64
    ipa:   nss-softokn-3.124.0-5.el9_8.x86_64
    ipa:   nss-softokn-freebl-3.124.0-5.el9_8.x86_64
    ipa:   nss-sysinit-3.124.0-5.el9_8.x86_64
    ipa:   nss-tools-3.124.0-5.el9_8.x86_64
    ipa:   nss-util-3.124.0-5.el9_8.x86_64
    ipa:   oddjob-0.34.7-7.el9.x86_64
    ipa:   oddjob-mkhomedir-0.34.7-7.el9.x86_64
    ipa:   open-sans-fonts-1.10-16.el9.noarch
    ipa:   opencryptoki-3.27.0-1.el9.x86_64
    ipa:   opencryptoki-ccatok-3.27.0-1.el9.x86_64
    ipa:   opencryptoki-libs-3.27.0-1.el9.x86_64
    ipa:   opendnssec-2.1.10-4.el9.x86_64
    ipa:   openldap-clients-2.6.13-1.el9.x86_64
    ipa:   openssl-perl-1:3.5.10-1.el9_9.x86_64
    ipa:   openssl-pkcs11-0.4.11-9.el9.x86_64
    ipa:   opus-1.3.1-10.el9.x86_64
    ipa:   pango-1.48.7-4.el9.x86_64
    ipa:   pipewire-1.4.11-1.1.el9_9.x86_64
    ipa:   pipewire-alsa-1.4.11-1.1.el9_9.x86_64
    ipa:   pipewire-jack-audio-connection-kit-1.4.11-1.1.el9_9.x86_64
    ipa:   pipewire-jack-audio-connection-kit-libs-1.4.11-1.1.el9_9.x86_64
    ipa:   pipewire-libs-1.4.11-1.1.el9_9.x86_64
    ipa:   pipewire-pulseaudio-1.4.11-1.1.el9_9.x86_64
    ipa:   pixman-0.40.0-6.el9_3.x86_64
    ipa:   pki-jackson-annotations-2.21-1.el9_8.noarch
    ipa:   pki-jackson-core-2.21.6-1.el9_9.1.noarch
    ipa:   pki-jackson-databind-2.21.6-1.el9_9.1.noarch
    ipa:   pki-jackson-jaxrs-json-provider-2.21.6-1.el9_8.noarch
    ipa:   pki-jackson-jaxrs-providers-2.21.6-1.el9_8.noarch
    ipa:   pki-jackson-module-jaxb-annotations-2.21.6-1.el9_8.noarch
    ipa:   pki-resteasy-client-3.0.26-20.el9_9.1.noarch
    ipa:   pki-resteasy-core-3.0.26-20.el9_9.1.noarch
    ipa:   pki-resteasy-jackson2-provider-3.0.26-20.el9_9.1.noarch
    ipa:   pki-resteasy-servlet-initializer-3.0.26-20.el9_9.1.noarch
    ipa:   policycoreutils-python-utils-3.6-9.el9.noarch
    ipa:   polkit-0.117-16.el9.x86_64
    ipa:   polkit-libs-0.117-16.el9.x86_64
    ipa:   polkit-pkla-compat-0.1-21.el9.x86_64
    ipa:   protobuf-c-1.3.3-13.el9.x86_64
    ipa:   publicsuffix-list-20210518-3.el9.noarch
    ipa:   pulseaudio-libs-15.0-3.el9.x86_64
    ipa:   python3-argcomplete-1.12.0-5.el9.0.1.noarch
    ipa:   python3-audit-3.1.5-9.el9.x86_64
    ipa:   python3-augeas-0.5.0-25.el9.noarch
    ipa:   python3-babel-2.9.1-2.el9.noarch
    ipa:   python3-bind-32:9.16.50-12.el9_9.1.noarch
    ipa:   python3-cffi-1.14.5-5.el9.x86_64
    ipa:   python3-chardet-4.0.0-5.el9.noarch
    ipa:   python3-cryptography-36.0.1-5.el9_6.x86_64
    ipa:   python3-decorator-4.4.2-6.el9.0.1.noarch
    ipa:   python3-distro-1.5.0-7.el9.noarch
    ipa:   python3-dns-2.6.1-3.el9.noarch
    ipa:   python3-gssapi-1.6.9-5.el9.x86_64
    ipa:   python3-idm-pki-11.7.1-2.el9_8.noarch
    ipa:   python3-idna-2.10-8.el9_8.noarch
    ipa:   python3-ipaclient-4.13.4-1.el9_9.2.noarch
    ipa:   python3-ipalib-4.13.4-1.el9_9.2.noarch
    ipa:   python3-ipaserver-4.13.4-1.el9_9.2.noarch
    ipa:   python3-jinja2-2.11.3-8.el9_5.noarch
    ipa:   python3-jwcrypto-1.6.1-1.el9_9.noarch
    ipa:   python3-kdcproxy-1.1.0-1.el9.noarch
    ipa:   python3-ldap-3.4.7-1.el9.x86_64
    ipa:   python3-lib389-2.9.0-6.el9_9.noarch
    ipa:   python3-libipa_hbac-2.9.9-3.el9.x86_64
    ipa:   python3-libsemanage-3.6-5.el9_6.x86_64
    ipa:   python3-lxml-4.6.5-3.el9_8.1.x86_64
    ipa:   python3-markupsafe-1.1.1-12.el9.x86_64
    ipa:   python3-mod_wsgi-4.7.1-12.el9_6.x86_64
    ipa:   python3-netaddr-0.10.1-3.el9.noarch
    ipa:   python3-netifaces-0.10.6-15.el9.x86_64
    ipa:   python3-ply-3.11-14.el9.0.1.noarch
    ipa:   python3-policycoreutils-3.6-9.el9.noarch
    ipa:   python3-psutil-5.8.0-12.el9.x86_64
    ipa:   python3-pyasn1-0.6.4-1.el9_9.4.noarch
    ipa:   python3-pyasn1-modules-0.6.4-1.el9_9.4.noarch
    ipa:   python3-pycparser-2.20-6.el9.noarch
    ipa:   python3-pysocks-1.7.1-12.el9.0.1.noarch
    ipa:   python3-pytz-2021.1-5.el9.noarch
    ipa:   python3-pyusb-1.0.2-13.el9.noarch
    ipa:   python3-pyyaml-5.4.1-6.el9.x86_64
    ipa:   python3-qrcode-8.0-2.el9.noarch
    ipa:   python3-requests-2.25.1-10.el9_6.noarch
    ipa:   python3-setools-4.4.4-1.el9.x86_64
    ipa:   python3-setuptools-53.0.0-15.el9.noarch
    ipa:   python3-sss-2.9.9-3.el9.x86_64
    ipa:   python3-sss-murmur-2.9.9-3.el9.x86_64
    ipa:   python3-sssdconfig-2.9.9-3.el9.noarch
    ipa:   python3-urllib3-1.26.5-8.el9_8.2.noarch
    ipa:   python3-yubico-1.3.3-7.el9.noarch
    ipa:   quota-1:4.09-4.el9.x86_64
    ipa:   quota-nls-1:4.09-4.el9.noarch
    ipa:   rocky-logos-httpd-90.17-1.el9.noarch
    ipa:   rocky-logos-ipa-90.17-1.el9.noarch
    ipa:   rpcbind-1.2.6-7.el9_8.1.x86_64
    ipa:   rtkit-0.11-29.el9.x86_64
    ipa:   samba-client-libs-4.24.5-2.el9.x86_64
    ipa:   samba-common-4.24.5-2.el9.noarch
    ipa:   samba-core-libs-4.24.5-2.el9.x86_64
    ipa:   samba-ndr-libs-4.24.5-2.el9.x86_64
    ipa:   shared-mime-info-2.1-5.el9.x86_64
    ipa:   slapi-nis-0.60.0-5.el9_3.x86_64
    ipa:   slf4j-1.7.30-16.el9.noarch
    ipa:   slf4j-jdk14-1.7.30-16.el9.noarch
    ipa:   softhsm-2.6.1-11.el9.x86_64
    ipa:   sound-theme-freedesktop-0.8-17.el9.0.1.noarch
    ipa:   sqlite-3.34.1-11.el9_8.x86_64
    ipa:   sscg-4.0.3-2.el9.x86_64
    ipa:   sssd-common-pac-2.9.9-3.el9.x86_64
    ipa:   sssd-dbus-2.9.9-3.el9.x86_64
    ipa:   sssd-idp-2.9.9-3.el9.x86_64
    ipa:   sssd-ipa-2.9.9-3.el9.x86_64
    ipa:   sssd-krb5-2.9.9-3.el9.x86_64
    ipa:   sssd-krb5-common-2.9.9-3.el9.x86_64
    ipa:   sssd-nfs-idmap-2.9.9-3.el9.x86_64
    ipa:   sssd-passkey-2.9.9-3.el9.x86_64
    ipa:   sssd-tools-2.9.9-3.el9.x86_64
    ipa:   tomcat-1:9.0.123-1.el9_9.noarch
    ipa:   tomcat-el-3.0-api-1:9.0.123-1.el9_9.noarch
    ipa:   tomcat-jsp-2.3-api-1:9.0.123-1.el9_9.noarch
    ipa:   tomcat-lib-1:9.0.123-1.el9_9.noarch
    ipa:   tomcat-native-1:1.3.10-1.el9.x86_64
    ipa:   tomcat-servlet-4.0-api-1:9.0.123-1.el9_9.noarch
    ipa:   tracker-3.1.2-3.el9_1.x86_64
    ipa:   ttmkfdir-3.0.9-65.el9.x86_64
    ipa:   tzdata-java-2026f-1.el9_8.noarch
    ipa:   webkit2gtk3-jsc-2.54.3-1.el9_9.x86_64
    ipa:   webrtc-audio-processing-0.3.1-8.el9.0.1.x86_64
    ipa:   wireplumber-0.5.12-1.el9.x86_64
    ipa:   wireplumber-libs-0.5.12-1.el9.x86_64
    ipa:   words-3.0-39.el9.0.1.noarch
    ipa:   xkeyboard-config-2.33-2.el9.0.1.noarch
    ipa:   xml-common-0.6.3-58.el9.noarch
    ipa:   xml-commons-apis-1.4.01-39.el9.noarch
    ipa:   xml-commons-resolver-1.2-42.el9.noarch
    ipa:   xorg-x11-fonts-Type1-7.5-33.el9.noarch
    ipa:
    ipa: Complete!
    ipa: Created symlink /etc/systemd/system/dbus-org.fedoraproject.FirewallD1.service → /usr/lib/systemd/system/firewalld.service.
    ipa: Created symlink /etc/systemd/system/multi-user.target.wants/firewalld.service → /usr/lib/systemd/system/firewalld.service.
    ipa: Required packages and base services are ready.
    ipa: success
    ipa: success
    ipa: success
    ipa: Firewall rules configured.
    ipa: Installing the FreeIPA server. This can take 10-25 minutes...
    ipa: Checking DNS domain poc.test., please wait ...
    ipa: Invalid IP address 127.0.1.1 for ipa.poc.test: cannot use loopbackIP address 127.0.1.1
    ipa: Checking DNS domain 56.168.192.in-addr.arpa., please wait ...
    ipa: Reverse zone 56.168.192.in-addr.arpa. will be created
    ipa: Synchronizing time
    ipa: No SRV records of NTP servers found and no NTP server or pool address was provided.
    ipa: Attempting to sync time with chronyc.
    ipa: Time synchronization was successful.
    ipa:
    ipa: The log file for this installation can be found in /var/log/ipaserver-install.log
    ipa: ==============================================================================
    ipa: This program will set up the IPA Server.
    ipa: Version 4.13.4
    ipa:
    ipa: This includes:
    ipa:   * Configure a stand-alone CA (dogtag) for certificate management
    ipa:   * Configure the NTP client (chronyd)
    ipa:   * Create and configure an instance of Directory Server
    ipa:   * Create and configure a Kerberos Key Distribution Center (KDC)
    ipa:   * Configure Apache (httpd)
    ipa:   * Configure DNS (bind)
    ipa:   * Configure SID generation
    ipa:   * Configure the KDC to enable PKINIT
    ipa:
    ipa: Warning: skipping DNS resolution of host ipa.poc.test
    ipa: Checking DNS forwarders, please wait ...
    ipa: Using reverse zone(s) 56.168.192.in-addr.arpa.
    ipa: Trust is configured but no NetBIOS domain name found, setting it now.
    ipa:
    ipa: The IPA Master Server will be configured with:
    ipa: Hostname:       ipa.poc.test
    ipa: IP address(es): 192.168.56.10
    ipa: Domain name:    poc.test
    ipa: Realm name:     POC.TEST
    ipa:
    ipa: The CA will be configured with:
    ipa: Subject DN:   CN=Certificate Authority,O=POC.TEST
    ipa: Subject base: O=POC.TEST
    ipa: Chaining:     self-signed
    ipa:
    ipa: BIND DNS server will be configured to serve IPA domain with:
    ipa: Forwarders:       1.1.1.1
    ipa: Forward policy:   only
    ipa: Reverse zone(s):  56.168.192.in-addr.arpa.
    ipa:
    ipa: Disabled p11-kit-proxy
    ipa: Using default chrony configuration.
    ipa: Configuring directory server (dirsrv). Estimated time: 30 seconds
    ipa:   [1/44]: creating directory server instance
    ipa: Validate installation settings ...
    ipa: Create file system structures ...
    ipa: SELinux is disabled, will not relabel ports or files.
    ipa: Create database backend: dc=poc,dc=test ...
    ipa: Perform post-installation tasks ...
    ipa:   [2/44]: tune ldbm plugin
    ipa:   [3/44]: adding default schema
    ipa:   [4/44]: enabling memberof plugin
    ipa:   [5/44]: enabling winsync plugin
    ipa:   [6/44]: configure password logging
    ipa:   [7/44]: configuring replication version plugin
    ipa:   [8/44]: enabling IPA enrollment plugin
    ipa:   [9/44]: configuring krbPrincipalMatch plugin
    ipa:   [10/44]: configuring uniqueness plugin
    ipa:   [11/44]: configuring uuid plugin
    ipa:   [12/44]: configuring modrdn plugin
    ipa:   [13/44]: configuring DNS plugin
    ipa:   [14/44]: enabling entryUSN plugin
    ipa:   [15/44]: configuring lockout plugin
    ipa:   [16/44]: configuring graceperiod plugin
    ipa:   [17/44]: configuring topology plugin
    ipa:   [18/44]: creating indices
    ipa:   [19/44]: enabling referential integrity plugin
    ipa:   [20/44]: configuring certmap.conf
    ipa:   [21/44]: configure new location for managed entries
    ipa:   [22/44]: configure dirsrv ccache and keytab
    ipa:   [23/44]: enabling SASL mapping fallback
    ipa:   [24/44]: restarting directory server
    ipa:   [25/44]: adding sasl mappings to the directory
    ipa:   [26/44]: adding default layout
    ipa:   [27/44]: adding delegation layout
    ipa:   [28/44]: creating container for managed entries
    ipa:   [29/44]: configuring user private groups
    ipa:   [30/44]: configuring netgroups from hostgroups
    ipa:   [31/44]: creating default Sudo bind user
    ipa:   [32/44]: creating default Auto Member layout
    ipa:   [33/44]: adding range check plugin
    ipa:   [34/44]: creating default HBAC rule allow_all
    ipa:   [35/44]: adding entries for topology management
    ipa:   [36/44]: initializing group membership
    ipa:   [37/44]: adding master entry
    ipa:   [38/44]: initializing domain level
    ipa:   [39/44]: configuring Posix uid/gid generation
    ipa:   [40/44]: adding replication acis
    ipa:   [41/44]: activating sidgen plugin
    ipa:   [42/44]: activating extdom plugin
    ipa:   [43/44]: configuring directory to start on boot
    ipa:   [44/44]: restarting directory server
    ipa: Done configuring directory server (dirsrv).
    ipa: Configuring Kerberos KDC (krb5kdc)
    ipa:   [1/11]: adding kerberos container to the directory
    ipa:   [2/11]: configuring KDC
    ipa:   [3/11]: initialize kerberos container
    ipa:   [4/11]: adding default ACIs
    ipa:   [5/11]: creating a keytab for the directory
    ipa:   [6/11]: creating a keytab for the machine
    ipa:   [7/11]: adding the password extension to the directory
    ipa:   [8/11]: creating anonymous principal
    ipa:   [9/11]: starting the KDC
    ipa:   [10/11]: configuring KDC to start on boot
    ipa:   [11/11]: enable PAC ticket signature support
    ipa: Done configuring Kerberos KDC (krb5kdc).
    ipa: Configuring kadmin
    ipa:   [1/2]: starting kadmin
    ipa:   [2/2]: configuring kadmin to start on boot
    ipa: Done configuring kadmin.
    ipa: Configuring ipa-custodia
    ipa:   [1/5]: Making sure custodia container exists
    ipa:   [2/5]: Generating ipa-custodia config file
    ipa:   [3/5]: Generating ipa-custodia keys
    ipa:   [4/5]: starting ipa-custodia
    ipa:   [5/5]: configuring ipa-custodia to start on boot
    ipa: Done configuring ipa-custodia.
    ipa: Configuring certificate server (pki-tomcatd). Estimated time: 3 minutes
    ipa:   [1/32]: configuring certificate server instance
    ipa:   [2/32]: stopping certificate server instance to update CS.cfg
    ipa:   [3/32]: backing up CS.cfg
    ipa:   [4/32]: Add ipa-pki-wait-running
    ipa: Set start up timeout of pki-tomcatd service to 90 seconds
    ipa:   [5/32]: secure AJP connector
    ipa:   [6/32]: reindex attributes
    ipa:   [7/32]: exporting Dogtag certificate store pin
    ipa:   [8/32]: disabling nonces
    ipa:   [9/32]: set up CRL publishing
    ipa:   [10/32]: enable PKIX certificate path discovery and validation
    ipa:   [11/32]: authorizing RA to modify profiles
    ipa:   [12/32]: authorizing RA to manage lightweight CAs
    ipa:   [13/32]: Ensure lightweight CAs container exists
    ipa:   [14/32]: Enable lightweight CA monitor
    ipa:   [15/32]: Ensuring backward compatibility
    ipa:   [16/32]: updating IPA configuration
    ipa:   [17/32]: starting certificate server instance
    ipa:   [18/32]: configure certmonger for renewals
    ipa:   [19/32]: requesting RA certificate from CA
    ipa:   [20/32]: publishing the CA certificate
    ipa:   [21/32]: adding RA agent as a trusted user
    ipa:   [22/32]: configure certificate renewals
    ipa:   [23/32]: Configure HTTP to proxy connections
    ipa:   [24/32]: enabling CA instance
    ipa:   [25/32]: importing IPA certificate profiles
    ipa: Getting PKI server info from /pki/v2/info
    ipa: Getting PKI server info from /pki/v2/info
    ipa: Getting PKI server info from /pki/v2/info
    ipa: Getting PKI server info from /pki/v2/info
    ipa: Getting PKI server info from /pki/v2/info
    ipa:   [26/32]: migrating certificate profiles to LDAP
    ipa:   [27/32]: adding default CA ACL
    ipa:   [28/32]: adding 'ipa' CA entry
    ipa: Getting PKI server info from /pki/v2/info
    ipa:   [29/32]: Recording random serial number state
    ipa:   [30/32]: Recording HSM configuration state
    ipa:   [31/32]: configuring certmonger renewal for lightweight CAs
    ipa:   [32/32]: deploying ACME service
    ipa: Done configuring certificate server (pki-tomcatd).
    ipa: Configuring directory server (dirsrv)
    ipa:   [1/3]: configuring TLS for DS instance
    ipa:   [2/3]: adding CA certificate entry
    ipa:   [3/3]: restarting directory server
    ipa: Done configuring directory server (dirsrv).
    ipa: Configuring ipa-otpd
    ipa:   [1/2]: starting ipa-otpd
    ipa:   [2/2]: configuring ipa-otpd to start on boot
    ipa: Done configuring ipa-otpd.
    ipa: Configuring the web interface (httpd)
    ipa:   [1/21]: stopping httpd
    ipa:   [2/21]: backing up ssl.conf
    ipa:   [3/21]: configuring mod_ssl certificate paths
    ipa:   [4/21]: setting mod_ssl protocol list
    ipa:   [5/21]: configuring mod_ssl log directory
    ipa:   [6/21]: disabling mod_ssl OCSP
    ipa:   [7/21]: adding URL rewriting rules
    ipa:   [8/21]: configuring httpd
    ipa: Nothing to do for configure_httpd_wsgi_conf
    ipa:   [9/21]: setting up httpd keytab
    ipa:   [10/21]: configuring Gssproxy
    ipa:   [11/21]: setting up ssl
    ipa:   [12/21]: configure certmonger for renewals
    ipa:   [13/21]: publish CA cert
    ipa:   [14/21]: clean up any existing httpd ccaches
    ipa:   [15/21]: enable ccache sweep
    ipa:   [16/21]: configuring SELinux for httpd
    ipa:   [17/21]: create KDC proxy config
    ipa:   [18/21]: enable KDC proxy
    ipa:   [19/21]: starting httpd
    ipa:   [20/21]: configuring httpd to start on boot
    ipa:   [21/21]: enabling oddjobd
    ipa: Done configuring the web interface (httpd).
    ipa: Configuring Kerberos KDC (krb5kdc)
    ipa:   [1/1]: installing X509 Certificate for PKINIT
    ipa: Done configuring Kerberos KDC (krb5kdc).
    ipa: Applying LDAP updates
    ipa: Upgrading IPA:. Estimated time: 1 minute 30 seconds
    ipa:   [1/10]: stopping directory server
    ipa:   [2/10]: saving configuration
    ipa:   [3/10]: disabling listeners
    ipa:   [4/10]: enabling DS global lock
    ipa:   [5/10]: disabling Schema Compat
    ipa:   [6/10]: starting directory server
    ipa:   [7/10]: upgrading server
    ipa: dnaRemoteBindMethod is set on the global DNA entry already.
    ipa: dnaRemoteBindMethod is set on the global DNA entry already.
    ipa:   [8/10]: stopping directory server
    ipa:   [9/10]: restoring configuration
    ipa:   [10/10]: starting directory server
    ipa: Done.
    ipa: Restarting the KDC
    ipa: dnssec-validation yes
    ipa: Configuring DNS (named)
    ipa:   [1/13]: generating rndc key file
    ipa:   [2/13]: adding DNS container
    ipa:   [3/13]: setting up our zone
    ipa:   [4/13]: setting up reverse zone
    ipa:   [5/13]: setting up our own record
    ipa:   [6/13]: setting up records for other masters
    ipa:   [7/13]: adding NS record to the zones
    ipa:   [8/13]: setting up kerberos principal
    ipa:   [9/13]: setting up LDAPI autobind
    ipa:   [10/13]: setting up named.conf
    ipa: created new /etc/named.conf
    ipa: created named user config '/etc/named/ipa-ext.conf'
    ipa: created named user config '/etc/named/ipa-options-ext.conf'
    ipa: created named user config '/etc/named/ipa-logging-ext.conf'
    ipa:   [11/13]: setting up server configuration
    ipa:   [12/13]: configuring named to start on boot
    ipa:   [13/13]: changing resolv.conf to point to ourselves
    ipa: Done configuring DNS (named).
    ipa: Restarting the web server to pick up resolv.conf changes
    ipa: Configuring DNS key synchronization service (ipa-dnskeysyncd)
    ipa:   [1/7]: checking status
    ipa:   [2/7]: setting up bind-dyndb-ldap working directory
    ipa:   [3/7]: setting up kerberos principal
    ipa:   [4/7]: setting up SoftHSM
    ipa:   [5/7]: adding DNSSEC containers
    ipa:   [6/7]: creating replica keys
    ipa:   [7/7]: configuring ipa-dnskeysyncd to start on boot
    ipa: Done configuring DNS key synchronization service (ipa-dnskeysyncd).
    ipa: Restarting ipa-dnskeysyncd
    ipa: Restarting named
    ipa: Updating DNS system records
    ipa: Configuring SID generation
    ipa:   [1/8]: adding RID bases
    ipa:   [2/8]: creating samba domain object
    ipa:   [3/8]: adding admin(group) SIDs
    ipa:   [4/8]: updating Kerberos config
    ipa: 'dns_lookup_kdc' already set to 'true', nothing to do.
    ipa:   [5/8]: activating sidgen task
    ipa:   [6/8]: restarting Directory Server to take MS PAC and LDAP plugins changes into account
    ipa:   [7/8]: adding fallback group
    ipa:   [8/8]: adding SIDs to existing users and groups
    ipa: This step may take considerable amount of time, please wait..
    ipa: Done.
    ipa: Configuring client side components
    ipa: Using existing certificate '/etc/ipa/ca.crt'.
    ipa: Client hostname: ipa.poc.test
    ipa: Realm: POC.TEST
    ipa: DNS Domain: poc.test
    ipa: IPA Server: ipa.poc.test
    ipa: BaseDN: dc=poc,dc=test
    ipa: Configured /etc/sssd/sssd.conf
    ipa: Systemwide CA database updated.
    ipa: Adding SSH public key from /etc/ssh/ssh_host_ed25519_key.pub
    ipa: Adding SSH public key from /etc/ssh/ssh_host_rsa_key.pub
    ipa: Adding SSH public key from /etc/ssh/ssh_host_ecdsa_key.pub
    ipa: SSSD enabled
    ipa: Configured /etc/openldap/ldap.conf
    ipa: Configured /etc/ssh/ssh_config
    ipa: Configured /etc/ssh/sshd_config.d/04-ipa.conf
    ipa: Configuring poc.test as NIS domain.
    ipa: Client configuration complete.
    ipa: The ipa-client-install command was successful
    ipa: This program will set up IPA client.
    ipa: Version 4.13.4
    ipa:
    ipa:
    ipa:
    ipa: Enabling and restarting the IPA service
    ipa: The ipa-server-install command was successful
    ipa: ==============================================================================
    ipa: Setup complete
    ipa:
    ipa: Next steps:
    ipa:        1. You must make sure these network ports are open:
    ipa:                TCP Ports:
    ipa:                  * 80, 443: HTTP/HTTPS
    ipa:                  * 389, 636: LDAP/LDAPS
    ipa:                  * 88, 464: kerberos
    ipa:                  * 53: bind
    ipa:                UDP Ports:
    ipa:                  * 88, 464: kerberos
    ipa:                  * 53: bind
    ipa:                  * 123: ntp
    ipa:
    ipa:        2. You can now obtain a kerberos ticket using the command: 'kinit admin'
    ipa:           This ticket will allow you to use the IPA tools (e.g., ipa user-add)
    ipa:           and the web user interface.
    ipa:
    ipa: Be sure to back up the CA certificates stored in /root/cacert.p12
    ipa: These files are required to create replicas. The password for these
    ipa: files is the Directory Manager password
    ipa: ipa-server-install completed.
    ipa: Starting FreeIPA services...
    ipa: Starting Directory Service
    ipa: Starting krb5kdc Service
    ipa: Starting kadmin Service
    ipa: Starting named Service
    ipa: Starting httpd Service
    ipa: Starting ipa-custodia Service
    ipa: Starting pki-tomcatd Service
    ipa: Starting ipa-otpd Service
    ipa: Starting ipa-dnskeysyncd Service
    ipa: Waiting for the FreeIPA web service...
    ipa: FreeIPA web interface is responding.
    ipa: Obtaining an administrator Kerberos ticket...
    ipa: Password for admin@POC.TEST:
    ipa: Creating the central test user alice...
    ipa: ------------------
    ipa: Added user "alice"
    ipa: ------------------
    ipa:   User login: alice
    ipa:   First name: Alice
    ipa:   Last name: Tester
    ipa:   Full name: Alice Tester
    ipa:   Display name: Alice Tester
    ipa:   Initials: AT
    ipa:   Home directory: /home/alice
    ipa:   GECOS: Alice Tester
    ipa:   Login shell: /bin/sh
    ipa:   Principal name: alice@POC.TEST
    ipa:   Principal alias: alice@POC.TEST
    ipa:   User password expiration: 20261211111946Z
    ipa:   Email address: alice@poc.test
    ipa:   UID: 110800003
    ipa:   GID: 110800003
    ipa:   Password: True
    ipa:   Member of groups: ipausers
    ipa:   Kerberos keys available: True
    ipa: Creating group linux-admins...
    ipa: --------------------------
    ipa: Added group "linux-admins"
    ipa: --------------------------
    ipa:   Group name: linux-admins
    ipa:   Description: PoC Linux administrators
    ipa:   GID: 110800004
    ipa: Adding alice to linux-admins...
    ipa:   Group name: linux-admins
    ipa:   Description: PoC Linux administrators
    ipa:   GID: 110800004
    ipa:   Member users: alice
    ipa: -------------------------
    ipa: Number of members added 1
    ipa: -------------------------
    ipa: Creating sudo rule linux-admin-sudo...
    ipa: ----------------------------------
    ipa: Added Sudo Rule "linux-admin-sudo"
    ipa: ----------------------------------
    ipa:   Rule name: linux-admin-sudo
    ipa:   Description: Central sudo access for PoC Linux administrators
    ipa:   Enabled: True
    ipa: -------------------------------------
    ipa: Modified Sudo Rule "linux-admin-sudo"
    ipa: -------------------------------------
    ipa:   Rule name: linux-admin-sudo
    ipa:   Description: Central sudo access for PoC Linux administrators
    ipa:   Enabled: True
    ipa:   Host category: all
    ipa: -------------------------------------
    ipa: Modified Sudo Rule "linux-admin-sudo"
    ipa: -------------------------------------
    ipa:   Rule name: linux-admin-sudo
    ipa:   Description: Central sudo access for PoC Linux administrators
    ipa:   Enabled: True
    ipa:   Host category: all
    ipa:   Command category: all
    ipa:   Rule name: linux-admin-sudo
    ipa:   Description: Central sudo access for PoC Linux administrators
    ipa:   Enabled: True
    ipa:   Host category: all
    ipa:   Command category: all
    ipa:   User Groups: linux-admins
    ipa: -------------------------
    ipa: Number of members added 1
    ipa: -------------------------
    ipa: ------------------------------------------------------------
    ipa: Added option "!authenticate" to Sudo Rule "linux-admin-sudo"
    ipa: ------------------------------------------------------------
    ipa:   Rule name: linux-admin-sudo
    ipa:   Description: Central sudo access for PoC Linux administrators
    ipa:   Enabled: True
    ipa:   Host category: all
    ipa:   Command category: all
    ipa:   User Groups: linux-admins
    ipa:   Sudo Option: !authenticate
    ipa:
    ipa: Checking FreeIPA service status...
    ipa: ipa: INFO: The ipactl command was successful
    ipa: Directory Service: RUNNING
    ipa: krb5kdc Service: RUNNING
    ipa: kadmin Service: RUNNING
    ipa: named Service: RUNNING
    ipa: httpd Service: RUNNING
    ipa: ipa-custodia Service: RUNNING
    ipa: pki-tomcatd Service: RUNNING
    ipa: ipa-otpd Service: RUNNING
    ipa: ipa-dnskeysyncd Service: RUNNING
    ipa:
    ipa: Checking the HTTPS listener...
    ipa:
    ipa: Checking the central user...
    ipa:   User login: alice
    ipa:   First name: Alice
    ipa:   Last name: Tester
    ipa:   Home directory: /home/alice
    ipa:   Login shell: /bin/sh
    ipa:   Principal name: alice@POC.TEST
    ipa:   Principal alias: alice@POC.TEST
    ipa:   Email address: alice@poc.test
    ipa:   UID: 110800003
    ipa:   GID: 110800003
    ipa:   Account disabled: False
    ipa:   Password: True
    ipa:   Member of groups: linux-admins, ipausers
    ipa:   Indirect Member of Sudo rule: linux-admin-sudo
    ipa:   Kerberos keys available: True
    ipa:
    ipa: Checking the central group...
    ipa:   Group name: linux-admins
    ipa:   Description: PoC Linux administrators
    ipa:   GID: 110800004
    ipa:   Member users: alice
    ipa:   Member of Sudo rule: linux-admin-sudo
    ipa:
    ipa: Checking the central sudo rule...
    ipa:   dn: ipaUniqueID=d312a3ca-f554-11f1-bbe3-0800270d8522,cn=sudorules,cn=sudo,dc=poc,dc=test
    ipa:   Rule name: linux-admin-sudo
    ipa:   Description: Central sudo access for PoC Linux administrators
    ipa:   Enabled: True
    ipa:   Host category: all
    ipa:   Command category: all
    ipa:   User Groups: linux-admins
    ipa:   Sudo Option: !authenticate
    ipa:   ipauniqueid: d312a3ca-f554-11f1-bbe3-0800270d8522
    ipa:   objectclass: ipaassociation, ipasudorule
    ipa:
    ipa: ============================================================
    ipa: FreeIPA server provisioning completed successfully.
    ipa: Web interface: https://ipa.poc.test/ipa/ui
    ipa: Credentials:   /root/POC-CREDENTIALS.txt
    ipa: Validation:    /root/POC-VALIDATION.txt
    ipa: Log:           /var/log/freeipa-poc-provision.log
    ipa: ============================================================
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\FreeIPA_lab> vagrant ssh
[vagrant@ipa ~]$ whoami
vagrant
```

```
[vagrant@ipa ~]$ id
uid=1000(vagrant) gid=1000(vagrant) groups=1000(vagrant),997(vboxsf)
```

```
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
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\FreeIPA_lab> vagrant ssh ipa
Last login: Fri Dec 11 09:10:11 2026 from 10.0.2.2
[vagrant@ipa ~]$ whoami
vagrant
```

```
[vagrant@ipa ~]$ hostname -f
ipa.poc.test
```

```
[vagrant@ipa ~]$ sudo kinit admin
Password for admin@POC.TEST:
```

```
[vagrant@ipa ~]$ sudo klist
Ticket cache: KCM:0
Default principal: admin@POC.TEST

Valid starting       Expires              Service principal
12/11/2026 09:20:29  12/12/2026 08:45:48  krbtgt/POC.TEST@POC.TEST
```

```
[vagrant@ipa ~]$ sudo ipa user-show alice
  User login: alice
  First name: Alice
  Last name: Tester
  Home directory: /home/alice
  Login shell: /bin/sh
  Principal name: alice@POC.TEST
  Principal alias: alice@POC.TEST
  Email address: alice@poc.test
  UID: 110800003
  GID: 110800003
  Account disabled: False
  Password: True
  Member of groups: linux-admins, ipausers
  Indirect Member of Sudo rule: linux-admin-sudo
  Kerberos keys available: True
```

```
[vagrant@ipa ~]$ sudo ipa group-show linux-admins
  Group name: linux-admins
  Description: PoC Linux administrators
  GID: 110800004
  Member users: alice
  Member of Sudo rule: linux-admin-sudo
```

```
[vagrant@ipa ~]$ sudo kinit admin
Password for admin@POC.TEST:
```

```
[vagrant@ipa ~]$ sudo klist
Ticket cache: KCM:0
Default principal: admin@POC.TEST

Valid starting       Expires              Service principal
12/11/2026 10:36:31  12/12/2026 10:00:04  krbtgt/POC.TEST@POC.TEST
```

```
[vagrant@ipa ~]$ sudo ipa user-show alice
  User login: alice
  First name: Alice
  Last name: Tester
  Home directory: /home/alice
  Login shell: /bin/sh
  Principal name: alice@POC.TEST
  Principal alias: alice@POC.TEST
  Email address: alice@poc.test
  UID: 110800003
  GID: 110800003
  Account disabled: False
  Password: True
  Member of groups: linux-admins, ipausers
  Indirect Member of Sudo rule: linux-admin-sudo
  Kerberos keys available: True
```

```
[vagrant@ipa ~]$ sudo ipa group-show linux-admins
  Group name: linux-admins
  Description: PoC Linux administrators
  GID: 110800004
  Member users: alice
  Member of Sudo rule: linux-admin-sudo
```

```
[vagrant@ipa ~]$ sudo kinit admin
Password for admin@POC.TEST:
```

```
[vagrant@ipa ~]$ sudo ipa group-remove-member linux-admins --users=alice
  Group name: linux-admins
  Description: PoC Linux administrators
  GID: 110800004
  Member of Sudo rule: linux-admin-sudo
---------------------------
Number of members removed 1
---------------------------
```

```
[vagrant@ipa ~]$ sudo ipa group-show linux-admins
  Group name: linux-admins
  Description: PoC Linux administrators
  GID: 110800004
  Member of Sudo rule: linux-admin-sudo
```

```
[vagrant@ipa ~]$ sudo ipa group-add-member linux-admins --users=alice
  Group name: linux-admins
  Description: PoC Linux administrators
  GID: 110800004
  Member users: alice
  Member of Sudo rule: linux-admin-sudo
-------------------------
Number of members added 1
-------------------------
```
