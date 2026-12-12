```
Trying 127.0.0.1...
Connected to 127.0.0.1.
Escape character is '^]'.
NetworkAutomationTool console is now available... Press RETURN to get started.
===> Création de l'environnement virtuel Python à /root/venv...
created virtual environment CPython3.11.13.final.0-64 in 15657ms
  creator CPython3Posix(dest=/root/venv, clear=False, no_vcs_ignore=False, global=False)
  seeder FromAppData(download=False, pip=bundle, setuptools=bundle, wheel=bundle, via=copy, app_data_dir=/root/.local/share/virtualenv)
    added seed packages: pip==23.3.1, setuptools==68.2.2, wheel==0.41.2
  activators BashActivator,CShellActivator,FishActivator,NushellActivator,PowerShellActivator,PythonActivator
===> Activation de l'environnement virtuel Python...
===> Exécution du script de préparation de l'environnement Python...
===> Démarrage du script de préparation de l'environnement root...
===> Répertoire existant : /root/.ansible
===> Création du répertoire : /root/playbooks
===> Variable d'environnement PLAYBOOKS_GIT_REPO_URL non définie. Clonage du dépôt de playbooks ignoré.
===> Copie de /tmp/ansible.cfg vers /root/.ansible.cfg
===> Fichier copié et permissions/propriétaire définis pour /root/.ansible.cfg.
===> Copie de /tmp/inventory.ini vers /root/playbooks/hosts
===> Fichier copié et permissions/propriétaire définis pour /root/playbooks/hosts.
===> Création du répertoire : /root/.terraform.d/plugin-cache
===> Création du fichier .terraformrc pour le cache des plugins à /root/.terraformrc
===> Création du répertoire : /root/.ssh
===> Création du fichier SSH config : /root/.ssh/config
===> Vérification de la présence des secrets et fichiers de configuration...
===> INFO: Aucune clé SSH (id_rsa, id_ecdsa, id_ed25519) n'a été trouvée.
===> Génération d'une nouvelle paire de clés ed25519...
===> Clé ed25519 générée avec succès à /root/.ssh/id_ed25519
===> Clé publique correspondante (à ajouter aux hôtes cibles) :
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOL0EU+KHlV5shVtxxblYv2/bOLQaWl4WshCI4LBJPsY root@NetworkAutomationTool
===> INFO: Aucun fichier de credentials AWS (~/.aws/credentials) trouvé. Nécessaire pour interagir avec AWS.
===> INFO: La variable ANSIBLE_VAULT_PASSWORD_FILE n'est pas définie. Nécessaire pour utiliser Ansible Vault.
===> Mise en place des fichiers par défaut...
===> Copie de /tmp/test_vsp_connection.yml vers /root/playbooks/test_vsp_connection.yml
===> Fichier copié et permissions/propriétaire définis pour /root/playbooks/test_vsp_connection.yml.
===> Fichier par défaut déjà existant, copie ignorée : /root/playbooks/hosts
===> Préparation de l'environnement root terminée.
===> Exécution de la commande CMD: bash -i
```

```
NetworkAutomationTool:~# hostname
NetworkAutomationTool
NetworkAutomationTool:~# python3 --version
Python 3.11.13
NetworkAutomationTool:~# ansible --version
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
ansible [core 2.18.6]
  config file = /root/.ansible.cfg
  configured module search path = ['/root/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /usr/lib/python3.11/site-packages/ansible
  ansible collection location = /root/.ansible/collections
  executable location = /usr/bin/ansible
  python version = 3.11.13 (main, Jun  9 2025, 08:59:37) [GCC 13.2.1 20231014] (/usr/bin/python3)
  jinja version = 3.1.6
  libyaml = True
 ```
 
 ```
NetworkAutomationTool:~# ip -br addr
BusyBox v1.36.1 (2024-06-12 06:28:12 UTC) multi-call binary.

Usage: ip [OPTIONS] address|route|link|tunnel|neigh|rule [ARGS]

OPTIONS := -f[amily] inet|inet6|link | -o[neline]

ip addr add|del IFADDR dev IFACE | show|flush [dev IFACE] [to PREFIX]
ip route list|flush|add|del|change|append|replace|test ROUTE
ip link set IFACE [up|down] [arp on|off] [multicast on|off]
	[promisc on|off] [mtu NUM] [name NAME] [qlen NUM] [address MAC]
	[master IFACE | nomaster] [netns PID]
ip tunnel add|change|del|show [NAME]
	[mode ipip|gre|sit] [remote ADDR] [local ADDR] [ttl TTL]
ip neigh show|flush [to PREFIX] [dev DEV] [nud STATE]
ip rule [list] | add|del SELECTOR ACTION
```

```
NetworkAutomationTool:~# ip route
NetworkAutomationTool:~# ip addr show
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
11: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UNKNOWN qlen 1000
    link/ether 02:42:ae:f4:88:00 brd ff:ff:ff:ff:ff:ff
    inet6 fe80::42:aeff:fef4:8800/64 scope link 
       valid_lft forever preferred_lft forever
```

```
NetworkAutomationTool:~# ip link show
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
11: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UNKNOWN qlen 1000
    link/ether 02:42:ae:f4:88:00 brd ff:ff:ff:ff:ff:ff
```

```
NetworkAutomationTool:~# command -v udhcpc
/sbin/udhcpc
NetworkAutomationTool:~# command -v dhclient
NetworkAutomationTool:~# udhcpc -i eth0 -q -n -t 5 -T 3
udhcpc: started, v1.36.1
udhcpc: broadcasting discover
udhcpc: broadcasting select for 192.168.121.3, server 192.168.121.1
udhcpc: lease of 192.168.121.3 obtained from 192.168.121.1, lease time 86400
NetworkAutomationTool:~# ip addr show eth0
11: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UNKNOWN qlen 1000
    link/ether 02:42:ae:f4:88:00 brd ff:ff:ff:ff:ff:ff
    inet 192.168.121.3/24 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::42:aeff:fef4:8800/64 scope link 
       valid_lft forever preferred_lft forever
```

```
NetworkAutomationTool:~# ping -c 4 192.168.121.1
PING 192.168.121.1 (192.168.121.1): 56 data bytes
64 bytes from 192.168.121.1: seq=0 ttl=255 time=343.772 ms
64 bytes from 192.168.121.1: seq=1 ttl=255 time=50.172 ms
64 bytes from 192.168.121.1: seq=2 ttl=255 time=21.707 ms
64 bytes from 192.168.121.1: seq=3 ttl=255 time=11.481 ms

--- 192.168.121.1 ping statistics ---
4 packets transmitted, 4 packets received, 0% packet loss
round-trip min/avg/max = 11.481/106.783/343.772 ms
```

```
NetworkAutomationTool:~# ping -c 4 8.8.8.8
PING 8.8.8.8 (8.8.8.8): 56 data bytes
64 bytes from 8.8.8.8: seq=0 ttl=114 time=363.387 ms
64 bytes from 8.8.8.8: seq=1 ttl=114 time=78.832 ms
64 bytes from 8.8.8.8: seq=2 ttl=114 time=114.858 ms
64 bytes from 8.8.8.8: seq=3 ttl=114 time=69.994 ms

--- 8.8.8.8 ping statistics ---
4 packets transmitted, 4 packets received, 0% packet loss
round-trip min/avg/max = 69.994/156.767/363.387 ms
```

```
NetworkAutomationTool:~# command -v ssh
/usr/bin/ssh
NetworkAutomationTool:~# ssh ansible@192.168.121.1
Unable to negotiate with 192.168.121.1 port 22: no matching host key type found. Their offer: ssh-rsa
NetworkAutomationTool:~# ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.1
Warning: Permanently added '192.168.121.1' (RSA) to the list of known hosts.
(ansible@192.168.121.1) Password: 
(ansible@192.168.121.1) Password: 
(ansible@192.168.121.1) Password: 
Connection closed by 192.168.121.1 port 22
```

```
NetworkAutomationTool:~# ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.1
Warning: Permanently added '192.168.121.1' (RSA) to the list of known hosts.
(ansible@192.168.121.1) Password: 

R1#exit
Connection to 192.168.121.1 closed by remote host.
Connection to 192.168.121.1 closed.
```

```
NetworkAutomationTool:~# ansible-galaxy collection list
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.

# /root/.ansible/collections/ansible_collections
Collection                                  Version
------------------------------------------- -------
tchevalleraud.extremenetworks_fabric_engine 0.0.1  
tchevalleraud.extremenetworks_switch_engine 0.0.1  
tchevalleraud.extremenetworks_xiqse         1.2.22 

# /usr/lib/python3.11/site-packages/ansible_collections
Collection                                  Version
------------------------------------------- -------
amazon.aws                                  9.5.0  
ansible.netcommon                           7.2.0  
ansible.posix                               1.6.2  
ansible.utils                               5.1.2  
ansible.windows                             2.8.0  
arista.eos                                  10.1.1 
awx.awx                                     24.6.1 
azure.azcollection                          3.4.0  
check_point.mgmt                            6.4.1  
chocolatey.chocolatey                       1.5.3  
cisco.aci                                   2.11.0 
cisco.asa                                   6.1.0  
cisco.dnac                                  6.31.3 
cisco.intersight                            2.1.0  
cisco.ios                                   9.2.0  
cisco.iosxr                                 10.3.1 
cisco.ise                                   2.10.0 
cisco.meraki                                2.21.3 
cisco.mso                                   2.10.0 
cisco.nxos                                  9.4.0  
cisco.ucs                                   1.16.0 
cloud.common                                4.2.0  
cloudscale_ch.cloud                         2.5.1  
community.aws                               9.3.0  
community.ciscosmb                          1.0.10 
community.crypto                            2.26.3 
community.digitalocean                      1.27.0 
community.dns                               3.2.5  
community.docker                            4.6.1  
community.general                           10.7.1 
community.grafana                           2.2.0  
community.hashi_vault                       6.2.0  
community.hrobot                            2.4.0  
community.library_inventory_filtering_v1    1.1.1  
community.libvirt                           1.4.0  
community.mongodb                           1.7.10 
community.mysql                             3.14.0 
community.network                           5.1.0  
community.okd                               4.0.2  
community.postgresql                        3.14.2 
community.proxmox                           1.0.1  
community.proxysql                          1.6.0  
community.rabbitmq                          1.5.0  
community.routeros                          3.8.0  
community.sap_libs                          1.4.2  
community.sops                              2.1.0  
community.vmware                            5.7.0  
community.windows                           2.4.0  
community.zabbix                            3.3.0  
containers.podman                           1.16.4 
cyberark.conjur                             1.3.3  
cyberark.pas                                1.0.35 
dellemc.enterprise_sonic                    2.5.1  
dellemc.openmanage                          9.12.1 
dellemc.powerflex                           2.6.0  
dellemc.unity                               2.0.0  
f5networks.f5_modules                       1.36.0 
fortinet.fortimanager                       2.9.1  
fortinet.fortios                            2.4.0  
google.cloud                                1.5.3  
grafana.grafana                             5.7.0  
hetzner.hcloud                              4.3.0  
hitachivantara.vspone_block                 3.5.0  
ibm.qradar                                  4.0.0  
ibm.spectrum_virtualize                     2.0.0  
ibm.storage_virtualize                      2.7.4  
ieisystem.inmanage                          3.0.0  
infinidat.infinibox                         1.4.5  
infoblox.nios_modules                       1.8.0  
inspur.ispim                                2.2.3  
junipernetworks.junos                       9.1.0  
kaytus.ksmanage                             2.0.0  
kubernetes.core                             5.3.0  
kubevirt.core                               2.2.3  
lowlydba.sqlserver                          2.6.1  
microsoft.ad                                1.9.1  
microsoft.iis                               1.0.2  
netapp.cloudmanager                         21.24.0
netapp.ontap                                22.14.0
netapp.storagegrid                          21.14.0
netapp_eseries.santricity                   1.4.1  
netbox.netbox                               3.21.0 
ngine_io.cloudstack                         2.5.0  
openstack.cloud                             2.4.1  
ovirt.ovirt                                 3.2.1  
purestorage.flasharray                      1.34.1 
purestorage.flashblade                      1.20.0 
sensu.sensu_go                              1.14.0 
splunk.es                                   4.0.0  
telekom_mms.icinga_director                 2.3.0  
theforeman.foreman                          4.2.0  
vmware.vmware                               1.11.0 
vmware.vmware_rest                          4.7.0  
vultr.cloud                                 1.13.0 
vyos.vyos                                   5.0.0  
wti.remote                                  1.0.10 
```

```
NetworkAutomationTool:~# python3 -c "import importlib.util; print('Paramiko:', bool(importlib.util.find_spec('paramiko'))); print('ansible_pylibssh:', bool(importlib.util.find_spec('ansible_pylibssh')))"
Paramiko: False
ansible_pylibssh: False
```

```
NetworkAutomationTool:~# python3 -m pip --version.

Usage:   
  /root/venv/bin/python3 -m pip <command> [options]

no such option: --version.
```

```
NetworkAutomationTool:~# python3 -m pip --version
pip 23.3.1 from /root/venv/lib/python3.11/site-packages/pip (python 3.11)
```

```
NetworkAutomationTool:~# which python3
python3 -c "import sys; print(sys.executable); print(sys.prefix)"
/root/venv/bin/python3
/root/venv/bin/python3
/root/venv
```

```
NetworkAutomationTool:~# which ansible
head -n 1 /usr/bin/ansible
/usr/bin/ansible
#!/usr/bin/python3
```

```
NetworkAutomationTool:~# /usr/bin/python3 -m pip --version
/usr/bin/python3: No module named pip
```

```
NetworkAutomationTool:~# echo "===== OPERATING SYSTEM ====="
cat /etc/os-release

echo "===== SYSTEM PYTHON ====="
/usr/bin/python3 --version

echo "===== VIRTUAL ENVIRONMENT ====="
python3 --version

echo "===== PACKAGE MANAGER ====="
command -v apt-get
command -v apk
command -v dnf
===== OPERATING SYSTEM =====
NAME="Alpine Linux"
ID=alpine
VERSION_ID=3.19.7
PRETTY_NAME="Alpine Linux v3.19"
HOME_URL="https://alpinelinux.org/"
BUG_REPORT_URL="https://gitlab.alpinelinux.org/alpine/aports/-/issues"
===== SYSTEM PYTHON =====
Python 3.11.13
===== VIRTUAL ENVIRONMENT =====
Python 3.11.13
===== PACKAGE MANAGER =====
/sbin/apk
NetworkAutomationTool:~# /usr/bin/python3: No module named pip
```

```
NetworkAutomationTool:~# echo "===== OPERATING SYSTEM ====="
cat /etc/os-release

echo "===== SYSTEM PYTHON ====="
/usr/bin/python3 --version

echo "===== VIRTUAL ENVIRONMENT ====="
python3 --version

echo "===== PACKAGE MANAGER ====="
command -v apt-get
command -v apk
command -v dnf
===== OPERATING SYSTEM =====
NAME="Alpine Linux"
ID=alpine
VERSION_ID=3.19.7
PRETTY_NAME="Alpine Linux v3.19"
HOME_URL="https://alpinelinux.org/"
BUG_REPORT_URL="https://gitlab.alpinelinux.org/alpine/aports/-/issues"
===== SYSTEM PYTHON =====
Python 3.11.13
===== VIRTUAL ENVIRONMENT =====
/sbin/apkKAGE MANAGER =====
bash: /usr/bin/python3:: No such file or directory
bash: NetworkAutomationTool:~#: command not found
NAME="Alpine Linux"
ID=alpine
VERSION_ID=3.19.7
PRETTY_NAME="Alpine Linux v3.19"
HOME_URL="https://alpinelinux.org/"
BUG_REPORT_URL="https://gitlab.alpinelinux.org/alpine/aports/-/issues"
===== SYSTEM PYTHON =====
Python 3.11.13
===== VIRTUAL ENVIRONMENT =====
Python 3.11.13
===== PACKAGE MANAGER =====
/sbin/apk
bash: =====: command not found
bash: =====: command not found
bash: Python: command not found
bash: =====: command not found
bash: Python: command not found
bash: =====: command not found
apk-tools 2.14.4, compiled for x86_64.

usage: apk [<OPTIONS>...] COMMAND [<ARGUMENTS>...]

Package installation and removal:
  add        Add packages to WORLD and commit changes
  del        Remove packages from WORLD and commit changes

System maintenance:
  fix        Fix, reinstall or upgrade packages without modifying WORLD
  update     Update repository indexes
  upgrade    Install upgrades available from repositories
  cache      Manage the local package cache

Querying package information:
  info       Give detailed information about packages or repositories
  list       List packages matching a pattern or other criteria
  dot        Render dependencies as graphviz graphs
  policy     Show repository policy for packages
  search     Search for packages by name or description

Repository maintenance:
  index      Create repository index file from packages
  fetch      Download packages from repositories to a local directory
  manifest   Show checksums of package contents
  verify     Verify package integrity and signature

Miscellaneous:
  audit      Audit system for changes
  stats      Show statistics about repositories and installations
  version    Compare package versions or perform tests on version strings

This apk has coffee making abilities.
For more information: man 8 apk
NetworkAutomationTool:~# apk add --no-cache py3-paramiko
fetch https://dl-cdn.alpinelinux.org/alpine/v3.19/main/x86_64/APKINDEX.tar.gz
fetch https://dl-cdn.alpinelinux.org/alpine/v3.19/community/x86_64/APKINDEX.tar.gz
(1/12) Installing py3-cparser (2.21-r4)
(2/12) Installing py3-cparser-pyc (2.21-r4)
(3/12) Installing py3-cffi (1.16.0-r0)
(4/12) Installing py3-cffi-pyc (1.16.0-r0)
(5/12) Installing py3-bcrypt (4.1.1-r0)
(6/12) Installing py3-bcrypt-pyc (4.1.1-r0)
(7/12) Installing py3-cryptography (41.0.7-r0)
(8/12) Installing py3-cryptography-pyc (41.0.7-r0)
(9/12) Installing py3-pynacl (1.5.0-r4)
(10/12) Installing py3-pynacl-pyc (1.5.0-r4)
(11/12) Installing py3-paramiko (3.4.0-r0)
(12/12) Installing py3-paramiko-pyc (3.4.0-r0)
OK: 130 MiB in 129 packages
NetworkAutomationTool:~# /usr/bin/python3 -c "import paramiko; print(paramiko.__version__)"
3.4.0
```

```NetworkAutomationTool:~# ansible-galaxy collection list cisco.ios
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.

# /usr/lib/python3.11/site-packages/ansible_collections
Collection Version
---------- -------
cisco.ios  9.2.0  
```

```
NetworkAutomationTool:~# mkdir -p ~/ansible-lab
cd ~/ansible-lab
```

```
NetworkAutomationTool:~/ansible-lab# cat > inventory.ini <<'EOF'
[routers]
R1 ansible_host=192.168.121.1

[routers:vars]
ansible_connection=ansible.netcommon.network_cli
ansible_network_os=cisco.ios.ios
ansible_user=ansible
ansible_network_cli_ssh_type=paramiko
EOF
```

```
NetworkAutomationTool:~/ansible-lab# cat > check-router.yml <<'EOF'
---
- name: Verify Cisco R1 connectivity
  hosts: routers
  gather_facts: false

  tasks:
    - name: Retrieve router information
      cisco.ios.ios_command:
        commands:
          - show version
          - show ip interface brief
      register: router_output

    - name: Display router information
      ansible.builtin.debug:
        var: router_output.stdout_lines
EOF
```

```
NetworkAutomationTool:~/ansible-lab# ansible-playbook -i inventory.ini check-router.yml --ask-pass -vv
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
ansible-playbook [core 2.18.6]
  config file = /root/.ansible.cfg
  configured module search path = ['/root/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /usr/lib/python3.11/site-packages/ansible
  ansible collection location = /root/.ansible/collections
  executable location = /usr/bin/ansible-playbook
  python version = 3.11.13 (main, Jun  9 2025, 08:59:37) [GCC 13.2.1 20231014] (/usr/bin/python3)
  jinja version = 3.1.6
  libyaml = True
Using /root/.ansible.cfg as config file
SSH password: 
Skipping callback 'default', as we already have a stdout callback.
Skipping callback 'minimal', as we already have a stdout callback.
Skipping callback 'oneline', as we already have a stdout callback.

PLAYBOOK: check-router.yml *****************************************************
1 plays in check-router.yml

PLAY [Verify Cisco R1 connectivity] ********************************************

TASK [Retrieve router information] *********************************************
task path: /root/ansible-lab/check-router.yml:7
fatal: [R1]: FAILED! => {"changed": false, "msg": "Failed to authenticate: Authentication failed: transport shut down or saw EOF"}

PLAY RECAP *********************************************************************
R1                         : ok=0    changed=0    unreachable=0    failed=1    skipped=0    rescued=0    ignored=0   

```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini check-router.yml --ask-pass -vv
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
ansible-playbook [core 2.18.6]
  config file = /root/.ansible.cfg
  configured module search path = ['/root/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /usr/lib/python3.11/site-packages/ansible
  ansible collection location = /root/.ansible/collections
  executable location = /usr/bin/ansible-playbook
  python version = 3.11.13 (main, Jun  9 2025, 08:59:37) [GCC 13.2.1 20231014] (/usr/bin/python3)
  jinja version = 3.1.6
  libyaml = True
Using /root/.ansible.cfg as config file
SSH password: 
Skipping callback 'default', as we already have a stdout callback.
Skipping callback 'minimal', as we already have a stdout callback.
Skipping callback 'oneline', as we already have a stdout callback.

PLAYBOOK: check-router.yml *****************************************************
1 plays in check-router.yml

PLAY [Verify Cisco R1 connectivity] ********************************************

TASK [Retrieve router information] *********************************************
task path: /root/ansible-lab/check-router.yml:7
ok: [R1] => {"changed": false, "stdout": ["Cisco IOS Software, 7200 Software (C7200-ADVENTERPRISEK9-M), Version 15.3(3)XB12, RELEASE SOFTWARE (fc2)\nTechnical Support: http://www.cisco.com/techsupport\nCopyright (c) 1986-2013 by Cisco Systems, Inc.\nCompiled Tue 19-Nov-13 04:39 by prod_rel_team\n\nROM: ROMMON Emulation Microcode\nBOOTLDR: 7200 Software (C7200-ADVENTERPRISEK9-M), Version 15.3(3)XB12, RELEASE SOFTWARE (fc2)\n\nR1 uptime is 1 hour, 40 minutes\nSystem returned to ROM by unknown reload cause - suspect boot_data[BOOT_COUNT] 0x0, BOOT_COUNT 0, BOOTDATA 19\nSystem image file is \"tftp://255.255.255.255/unknown\"\nLast reload reason: unknown reload cause - suspect boot_data[BOOT_COUNT] 0x0, BOOT_COUNT 0, BOOTDATA 19\n\n\n\nThis product contains cryptographic features and is subject to United\nStates and local country laws governing import, export, transfer and\nuse. Delivery of Cisco cryptographic products does not imply\nthird-party authority to import, export, distribute or use encryption.\nImporters, exporters, distributors and users are responsible for\ncompliance with U.S. and local country laws. By using this product you\nagree to comply with applicable laws and regulations. If you are unable\nto comply with U.S. and local laws, return this product immediately.\n\nA summary of U.S. laws governing Cisco cryptographic products may be found at:\nhttp://www.cisco.com/wwl/export/crypto/tool/stqrg.html\n\nIf you require further assistance please contact us by sending email to\nexport@cisco.com.\n\nCisco 7206VXR (NPE400) processor (revision A) with 491520K/32768K bytes of memory.\nProcessor board ID 4279256517\nR7000 CPU at 150MHz, Implementation 39, Rev 2.1, 256KB L2 Cache\n6 slot VXR midplane, Version 2.1\n\nLast reset from power-on\n\nPCI bus mb0_mb1 (Slots 0, 1, 3 and 5) has a capacity of 600 bandwidth points.\nCurrent configuration on bus mb0_mb1 has a total of 400 bandwidth points. \nThis configuration is within the PCI bus capacity and is supported. \n\nPCI bus mb2 (Slots 2, 4, 6) has a capacity of 600 bandwidth points.\nCurrent configuration on bus mb2 has a total of 0 bandwidth points \nThis configuration is within the PCI bus capacity and is supported. \n\nPlease refer to the following document \"Cisco 7200 Series Port Adaptor\nHardware Configuration Guidelines\" on Cisco.com <http://www.cisco.com>\nfor c7200 bandwidth points oversubscription and usage guidelines.\n\n\n2 FastEthernet interfaces\n509K bytes of NVRAM.\n\n8192K bytes of Flash internal SIMM (Sector size 256K).\n\n\nConfiguration register is 0x2102", "Any interface listed with OK? value \"NO\" does not have a valid configuration\n\nInterface                  IP-Address      OK? Method Status                Protocol\nFastEthernet0/0            192.168.121.1   YES manual up                    up      \nFastEthernet0/1            192.168.122.158 YES DHCP   up                    up      \nNVI0                       unassigned      NO  unset  up                    up"], "stdout_lines": [["Cisco IOS Software, 7200 Software (C7200-ADVENTERPRISEK9-M), Version 15.3(3)XB12, RELEASE SOFTWARE (fc2)", "Technical Support: http://www.cisco.com/techsupport", "Copyright (c) 1986-2013 by Cisco Systems, Inc.", "Compiled Tue 19-Nov-13 04:39 by prod_rel_team", "", "ROM: ROMMON Emulation Microcode", "BOOTLDR: 7200 Software (C7200-ADVENTERPRISEK9-M), Version 15.3(3)XB12, RELEASE SOFTWARE (fc2)", "", "R1 uptime is 1 hour, 40 minutes", "System returned to ROM by unknown reload cause - suspect boot_data[BOOT_COUNT] 0x0, BOOT_COUNT 0, BOOTDATA 19", "System image file is \"tftp://255.255.255.255/unknown\"", "Last reload reason: unknown reload cause - suspect boot_data[BOOT_COUNT] 0x0, BOOT_COUNT 0, BOOTDATA 19", "", "", "", "This product contains cryptographic features and is subject to United", "States and local country laws governing import, export, transfer and", "use. Delivery of Cisco cryptographic products does not imply", "third-party authority to import, export, distribute or use encryption.", "Importers, exporters, distributors and users are responsible for", "compliance with U.S. and local country laws. By using this product you", "agree to comply with applicable laws and regulations. If you are unable", "to comply with U.S. and local laws, return this product immediately.", "", "A summary of U.S. laws governing Cisco cryptographic products may be found at:", "http://www.cisco.com/wwl/export/crypto/tool/stqrg.html", "", "If you require further assistance please contact us by sending email to", "export@cisco.com.", "", "Cisco 7206VXR (NPE400) processor (revision A) with 491520K/32768K bytes of memory.", "Processor board ID 4279256517", "R7000 CPU at 150MHz, Implementation 39, Rev 2.1, 256KB L2 Cache", "6 slot VXR midplane, Version 2.1", "", "Last reset from power-on", "", "PCI bus mb0_mb1 (Slots 0, 1, 3 and 5) has a capacity of 600 bandwidth points.", "Current configuration on bus mb0_mb1 has a total of 400 bandwidth points. ", "This configuration is within the PCI bus capacity and is supported. ", "", "PCI bus mb2 (Slots 2, 4, 6) has a capacity of 600 bandwidth points.", "Current configuration on bus mb2 has a total of 0 bandwidth points ", "This configuration is within the PCI bus capacity and is supported. ", "", "Please refer to the following document \"Cisco 7200 Series Port Adaptor", "Hardware Configuration Guidelines\" on Cisco.com <http://www.cisco.com>", "for c7200 bandwidth points oversubscription and usage guidelines.", "", "", "2 FastEthernet interfaces", "509K bytes of NVRAM.", "", "8192K bytes of Flash internal SIMM (Sector size 256K).", "", "", "Configuration register is 0x2102"], ["Any interface listed with OK? value \"NO\" does not have a valid configuration", "", "Interface                  IP-Address      OK? Method Status                Protocol", "FastEthernet0/0            192.168.121.1   YES manual up                    up      ", "FastEthernet0/1            192.168.122.158 YES DHCP   up                    up      ", "NVI0                       unassigned      NO  unset  up                    up"]]}

TASK [Display router information] **********************************************
task path: /root/ansible-lab/check-router.yml:14
ok: [R1] => {
    "router_output.stdout_lines": [
        [
            "Cisco IOS Software, 7200 Software (C7200-ADVENTERPRISEK9-M), Version 15.3(3)XB12, RELEASE SOFTWARE (fc2)",
            "Technical Support: http://www.cisco.com/techsupport",
            "Copyright (c) 1986-2013 by Cisco Systems, Inc.",
            "Compiled Tue 19-Nov-13 04:39 by prod_rel_team",
            "",
            "ROM: ROMMON Emulation Microcode",
            "BOOTLDR: 7200 Software (C7200-ADVENTERPRISEK9-M), Version 15.3(3)XB12, RELEASE SOFTWARE (fc2)",
            "",
            "R1 uptime is 1 hour, 40 minutes",
            "System returned to ROM by unknown reload cause - suspect boot_data[BOOT_COUNT] 0x0, BOOT_COUNT 0, BOOTDATA 19",
            "System image file is \"tftp://255.255.255.255/unknown\"",
            "Last reload reason: unknown reload cause - suspect boot_data[BOOT_COUNT] 0x0, BOOT_COUNT 0, BOOTDATA 19",
            "",
            "",
            "",
            "This product contains cryptographic features and is subject to United",
            "States and local country laws governing import, export, transfer and",
            "use. Delivery of Cisco cryptographic products does not imply",
            "third-party authority to import, export, distribute or use encryption.",
            "Importers, exporters, distributors and users are responsible for",
            "compliance with U.S. and local country laws. By using this product you",
            "agree to comply with applicable laws and regulations. If you are unable",
            "to comply with U.S. and local laws, return this product immediately.",
            "",
            "A summary of U.S. laws governing Cisco cryptographic products may be found at:",
            "http://www.cisco.com/wwl/export/crypto/tool/stqrg.html",
            "",
            "If you require further assistance please contact us by sending email to",
            "export@cisco.com.",
            "",
            "Cisco 7206VXR (NPE400) processor (revision A) with 491520K/32768K bytes of memory.",
            "Processor board ID 4279256517",
            "R7000 CPU at 150MHz, Implementation 39, Rev 2.1, 256KB L2 Cache",
            "6 slot VXR midplane, Version 2.1",
            "",
            "Last reset from power-on",
            "",
            "PCI bus mb0_mb1 (Slots 0, 1, 3 and 5) has a capacity of 600 bandwidth points.",
            "Current configuration on bus mb0_mb1 has a total of 400 bandwidth points. ",
            "This configuration is within the PCI bus capacity and is supported. ",
            "",
            "PCI bus mb2 (Slots 2, 4, 6) has a capacity of 600 bandwidth points.",
            "Current configuration on bus mb2 has a total of 0 bandwidth points ",
            "This configuration is within the PCI bus capacity and is supported. ",
            "",
            "Please refer to the following document \"Cisco 7200 Series Port Adaptor",
            "Hardware Configuration Guidelines\" on Cisco.com <http://www.cisco.com>",
            "for c7200 bandwidth points oversubscription and usage guidelines.",
            "",
            "",
            "2 FastEthernet interfaces",
            "509K bytes of NVRAM.",
            "",
            "8192K bytes of Flash internal SIMM (Sector size 256K).",
            "",
            "",
            "Configuration register is 0x2102"
        ],
        [
            "Any interface listed with OK? value \"NO\" does not have a valid configuration",
            "",
            "Interface                  IP-Address      OK? Method Status                Protocol",
            "FastEthernet0/0            192.168.121.1   YES manual up                    up      ",
            "FastEthernet0/1            192.168.122.158 YES DHCP   up                    up      ",
            "NVI0                       unassigned      NO  unset  up                    up"
        ]
    ]
}

PLAY RECAP *********************************************************************
R1                         : ok=2    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   

```

```
NetworkAutomationTool:~/ansible-lab# cat > configure-router.yml <<'EOF'
---
- name: Configure Cisco R1 using Ansible
  hosts: routers
  gather_facts: false

  tasks:
    - name: Change router hostname
      cisco.ios.ios_config:
        lines:
          - hostname R1-ANSIBLE

    - name: Verify new hostname
      cisco.ios.ios_command:
        commands:
          - show running-config | include ^hostname
      register: hostname_result

    - name: Display hostname verification
      ansible.builtin.debug:
        var: hostname_result.stdout_lines
EOF
```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini configure-router.yml --ask-pass
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
SSH password: 

PLAY [Configure Cisco R1 using Ansible] ****************************************

TASK [Change router hostname] **************************************************
[WARNING]: To ensure idempotency and correct diff the input configuration lines
should be similar to how they appear if present in the running configuration on
device
changed: [R1]

TASK [Verify new hostname] *****************************************************
ok: [R1]

TASK [Display hostname verification] *******************************************
ok: [R1] => {
    "hostname_result.stdout_lines": [
        [
            "hostname R1-ANSIBLE"
        ]
    ]
}

PLAY RECAP *********************************************************************
R1                         : ok=3    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   

```