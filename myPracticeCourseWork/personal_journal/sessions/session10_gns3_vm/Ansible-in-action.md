```
Trying 127.0.0.1...
Connected to 127.0.0.1.
Escape character is '^]'.
NetworkAutomationTool console is now available... Press RETURN to get started.
===> Environnement virtuel Python existant à /root/venv.
===> Activation de l'environnement virtuel Python...
===> Exécution du script de préparation de l'environnement Python...
===> Démarrage du script de préparation de l'environnement root...
===> Répertoire existant : /root/.ansible
===> Répertoire existant : /root/playbooks
===> Variable d'environnement PLAYBOOKS_GIT_REPO_URL non définie. Clonage du dépôt de playbooks ignoré.
===> Copie de /tmp/ansible.cfg vers /root/.ansible.cfg
===> Fichier copié et permissions/propriétaire définis pour /root/.ansible.cfg.
===> Fichier d'inventaire existant : /root/playbooks/hosts
===> Répertoire existant : /root/.terraform.d/plugin-cache
===> Fichier .terraformrc existant : /root/.terraformrc
===> Répertoire existant : /root/.ssh
===> Fichier SSH config existant : /root/.ssh/config
===> Vérification de la présence des secrets et fichiers de configuration...
===> INFO: Clé SSH trouvée : ~/.ssh/id_ed25519
===> INFO: Aucun fichier de credentials AWS (~/.aws/credentials) trouvé. Nécessaire pour interagir avec AWS.
===> INFO: La variable ANSIBLE_VAULT_PASSWORD_FILE n'est pas définie. Nécessaire pour utiliser Ansible Vault.
===> Mise en place des fichiers par défaut...
===> Fichier par défaut déjà existant, copie ignorée : /root/playbooks/test_vsp_connection.yml
===> Fichier par défaut déjà existant, copie ignorée : /root/playbooks/hosts
===> Préparation de l'environnement root terminée.
===> Exécution de la commande CMD: bash -i
```

```
NetworkAutomationTool:~# ip addr show eth0
9: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UNKNOWN qlen 1000
    link/ether 02:42:ae:f4:88:00 brd ff:ff:ff:ff:ff:ff
    inet 192.168.121.11/24 scope global eth0
       valid_lft forever preferred_lft forever
    inet6 fe80::42:aeff:fef4:8800/64 scope link 
       valid_lft forever preferred_lft forever
```

```
NetworkAutomationTool:~# ping -c 4 192.168.121.1
PING 192.168.121.1 (192.168.121.1): 56 data bytes
64 bytes from 192.168.121.1: seq=0 ttl=255 time=4524.406 ms
64 bytes from 192.168.121.1: seq=1 ttl=255 time=3741.724 ms
64 bytes from 192.168.121.1: seq=2 ttl=255 time=2732.647 ms
64 bytes from 192.168.121.1: seq=3 ttl=255 time=1732.241 ms

--- 192.168.121.1 ping statistics ---
4 packets transmitted, 4 packets received, 0% packet loss
round-trip min/avg/max = 1732.241/3182.754/4524.406 ms
```

```
NetworkAutomationTool:~# ping -c 4 192.168.121.4
PING 192.168.121.4 (192.168.121.4): 56 data bytes
64 bytes from 192.168.121.4: seq=0 ttl=255 time=1998.444 ms
64 bytes from 192.168.121.4: seq=1 ttl=255 time=991.106 ms
64 bytes from 192.168.121.4: seq=2 ttl=255 time=27.839 ms
64 bytes from 192.168.121.4: seq=3 ttl=255 time=126.807 ms

--- 192.168.121.4 ping statistics ---
4 packets transmitted, 4 packets received, 0% packet loss
round-trip min/avg/max = 27.839/786.049/1998.444 ms
```

```
NetworkAutomationTool:~# ping -c 4 192.168.121.5
PING 192.168.121.5 (192.168.121.5): 56 data bytes
64 bytes from 192.168.121.5: seq=0 ttl=255 time=732.605 ms
64 bytes from 192.168.121.5: seq=1 ttl=255 time=14.892 ms
64 bytes from 192.168.121.5: seq=2 ttl=255 time=34.436 ms
64 bytes from 192.168.121.5: seq=3 ttl=255 time=155.149 ms

--- 192.168.121.5 ping statistics ---
4 packets transmitted, 4 packets received, 0% packet loss
round-trip min/avg/max = 14.892/234.270/732.605 ms
```

```
NetworkAutomationTool:~# ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.4
Warning: Permanently added '192.168.121.4' (RSA) to the list of known hosts.
(ansible@192.168.121.4) Password: 

R2#exit
Connection to 192.168.121.4 closed.
```

```
NetworkAutomationTool:~# ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.5
Warning: Permanently added '192.168.121.5' (RSA) to the list of known hosts.
(ansible@192.168.121.5) Password: 

R3#exit
Connection to 192.168.121.5 closed.
```

```
NetworkAutomationTool:~# cd ~/ansible-lab
```

```
NetworkAutomationTool:~/ansible-lab# cat > inventory.ini <<'EOF'
[core]
R1 ansible_host=192.168.121.1

[branches]
R2 ansible_host=192.168.121.4
R3 ansible_host=192.168.121.5

[routers:children]
core
branches

[routers:vars]
ansible_connection=ansible.netcommon.network_cli
ansible_network_os=cisco.ios.ios
ansible_user=ansible
ansible_network_cli_ssh_type=paramiko
EOF
```

```
NetworkAutomationTool:~/ansible-lab# cat > verify-routers.yml <<'EOF'
---
- name: Verify connectivity to all Cisco routers
  hosts: routers
  gather_facts: false

  tasks:
    - name: Retrieve router information
      cisco.ios.ios_command:
        commands:
          - show running-config | include ^hostname
          - show ip interface brief
          - show ip route
      register: router_information

    - name: Display router information
      ansible.builtin.debug:
        msg:
EOF       - "Routing table: {{ router_information.stdout_lines[2] }}"
```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini verify-routers.yml --ask-pass
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
SSH password: 

PLAY [Verify connectivity to all Cisco routers] ********************************

TASK [Retrieve router information] *********************************************
ok: [R3]
ok: [R2]
ok: [R1]

TASK [Display router information] **********************************************
ok: [R1] => {
    "msg": [
        "Router: R1",
        "Hostname: ['hostname R1-ANSIBLE']",
        "Interfaces: ['Interface                  IP-Address      OK? Method Status                Protocol', 'FastEthernet0/0            192.168.121.1   YES NVRAM  up                    up      ', 'FastEthernet0/1            192.168.122.158 YES DHCP   up                    up      ', 'NVI0                       192.168.121.1   YES unset  up                    up']",
        "Routing table: ['Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP', '       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ', '       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2', '       E1 - OSPF external type 1, E2 - OSPF external type 2', '       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2', '       ia - IS-IS inter area, * - candidate default, U - per-user static route', '       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP', '       a - application route', '       + - replicated route, % - next hop override', '', 'Gateway of last resort is 192.168.122.1 to network 0.0.0.0', '', 'S*    0.0.0.0/0 [1/0] via 192.168.122.1', '      192.168.121.0/24 is variably subnetted, 2 subnets, 2 masks', 'C        192.168.121.0/24 is directly connected, FastEthernet0/0', 'L        192.168.121.1/32 is directly connected, FastEthernet0/0', '      192.168.122.0/24 is variably subnetted, 2 subnets, 2 masks', 'C        192.168.122.0/24 is directly connected, FastEthernet0/1', 'L        192.168.122.158/32 is directly connected, FastEthernet0/1']"
    ]
}
ok: [R2] => {
    "msg": [
        "Router: R2",
        "Hostname: ['hostname R2']",
        "Interfaces: ['Interface                  IP-Address      OK? Method Status                Protocol', 'FastEthernet0/0            192.168.121.4   YES manual up                    up      ', 'FastEthernet0/1            unassigned      YES unset  administratively down down']",
        "Routing table: ['Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP', '       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ', '       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2', '       E1 - OSPF external type 1, E2 - OSPF external type 2', '       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2', '       ia - IS-IS inter area, * - candidate default, U - per-user static route', '       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP', '       a - application route', '       + - replicated route, % - next hop override', '', 'Gateway of last resort is not set', '', '      192.168.121.0/24 is variably subnetted, 2 subnets, 2 masks', 'C        192.168.121.0/24 is directly connected, FastEthernet0/0', 'L        192.168.121.4/32 is directly connected, FastEthernet0/0']"
    ]
}
ok: [R3] => {
    "msg": [
        "Router: R3",
        "Hostname: ['hostname R3']",
        "Interfaces: ['Interface                  IP-Address      OK? Method Status                Protocol', 'FastEthernet0/0            192.168.121.5   YES manual up                    up      ', 'FastEthernet0/1            unassigned      YES unset  administratively down down']",
        "Routing table: ['Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP', '       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ', '       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2', '       E1 - OSPF external type 1, E2 - OSPF external type 2', '       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2', '       ia - IS-IS inter area, * - candidate default, U - per-user static route', '       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP', '       a - application route', '       + - replicated route, % - next hop override', '', 'Gateway of last resort is not set', '', '      192.168.121.0/24 is variably subnetted, 2 subnets, 2 masks', 'C        192.168.121.0/24 is directly connected, FastEthernet0/0', 'L        192.168.121.5/32 is directly connected, FastEthernet0/0']"
    ]
}

PLAY RECAP *********************************************************************
R1                         : ok=2    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R2                         : ok=2    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R3                         : ok=2    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
```

```
NetworkAutomationTool:~/ansible-lab# cat > save-configs.yml <<'EOF'
---
- name: Save configurations on all Cisco routers
  hosts: routers
  gather_facts: false

  tasks:
    - name: Save running configuration if different from startup
      cisco.ios.ios_config:
        save_when: modified
EOF
```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini save-configs.yml --ask-pass
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
SSH password: 

PLAY [Save configurations on all Cisco routers] ********************************

TASK [Save running configuration if different from startup] ********************
ok: [R1]
changed: [R3]
changed: [R2]

PLAY RECAP *********************************************************************
R1                         : ok=1    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R2                         : ok=1    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R3                         : ok=1    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
```

```
NetworkAutomationTool:~/ansible-lab# mkdir -p backups
```

```
NetworkAutomationTool:~/ansible-lab# cat > backup-routers.yml <<'EOF'
---                                  cat > backup-routers.yml <<'EOF'
---ame: Backup configurations from all Cisco routers
- name: Backup configurations from all Cisco routers
  hosts: routersfalse
  gather_facts: false
  tasks:
  tasks:me: Backup current running configuration
    - name: Backup current running configuration
      cisco.ios.ios_config:
        backup: truens:
        backup_options: playbook_dir }}/backups"
          dir_path: "{{ playbook_dir }}/backups"
      register: backup_result
    - name: Display backup location
    - name: Display backup location
      ansible.builtin.debug: for {{ inventory_hostname }}: {{ backup_result.back        msg: "Backup created for {{ inventory_hostname }}: {{ backup_result.backup_path }}"
EOF
```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini backup-routers.yml --ask-pass
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
SSH password: 

PLAY [Backup configurations from all Cisco routers] ****************************

TASK [Backup current running configuration] ************************************
changed: [R2]
changed: [R1]
changed: [R3]

TASK [Display backup location] *************************************************
ok: [R1] => {
    "msg": "Backup created for R1: /root/ansible-lab/backups/R1_config.2026-12-06@09:41:18"
}
ok: [R2] => {
    "msg": "Backup created for R2: /root/ansible-lab/backups/R2_config.2026-12-06@09:41:17"
}
ok: [R3] => {
    "msg": "Backup created for R3: /root/ansible-lab/backups/R3_config.2026-12-06@09:41:19"
}

PLAY RECAP *********************************************************************
R1                         : ok=2    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R2                         : ok=2    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R3                         : ok=2    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
```

```
NetworkAutomationTool:~/ansible-lab# find backups -maxdepth 1 -type f -ls
find: unrecognized: -ls
BusyBox v1.36.1 (2024-06-12 06:28:12 UTC) multi-call binary.

Usage: find [-HL] [PATH]... [OPTIONS] [ACTIONS]

Search for files and perform actions on them.
First failed action stops processing of current file.
Defaults: PATH is current directory, action is '-print'

	-L,-follow	Follow symlinks
	-H		...on command line only
	-xdev		Don't descend directories on other filesystems
	-maxdepth N	Descend at most N levels. -maxdepth 0 applies
			actions to command line arguments only
	-mindepth N	Don't act on first N levels
	-depth		Act on directory *after* traversing it

Actions:
	( ACTIONS )	Group actions for -o / -a
	! ACT		Invert ACT's success/failure
	ACT1 [-a] ACT2	If ACT1 fails, stop, else do ACT2
	ACT1 -o ACT2	If ACT1 succeeds, stop, else do ACT2
			Note: -a has higher priority than -o
	-name PATTERN	Match file name (w/o directory name) to PATTERN
	-iname PATTERN	Case insensitive -name
	-path PATTERN	Match path to PATTERN
	-ipath PATTERN	Case insensitive -path
	-regex PATTERN	Match path to regex PATTERN
	-type X		File type is X (one of: f,d,l,b,c,s,p)
	-executable	File is executable
	-perm MASK	At least one mask bit (+MASK), all bits (-MASK),
			or exactly MASK bits are set in file's mode
	-mtime DAYS	mtime is greater than (+N), less than (-N),
			or exactly N days in the past
	-atime DAYS	atime +N/-N/N days in the past
	-ctime DAYS	ctime +N/-N/N days in the past
	-mmin MINS	mtime is greater than (+N), less than (-N),
			or exactly N minutes in the past
	-newer FILE	mtime is more recent than FILE's
	-inum N		File has inode number N
	-user NAME/ID	File is owned by given user
	-group NAME/ID	File is owned by given group
	-size N[bck]	File size is N (c:bytes,k:kbytes,b:512 bytes(def.))
			+/-N: file size is bigger/smaller than N
	-links N	Number of links is greater than (+N), less than (-N),
			or exactly N
	-empty		Match empty file/directory
	-prune		If current file is directory, don't descend into it
If none of the following actions is specified, -print is assumed
	-print		Print file name
	-print0		Print file name, NUL terminated
	-exec CMD ARG ;	Run CMD with all instances of {} replaced by
			file name. Fails if CMD exits with nonzero
	-exec CMD ARG + Run CMD with {} replaced by list of file names
	-delete		Delete current file/directory. Turns on -depth option
	-quit		Exit
```

```
NetworkAutomationTool:~/ansible-lab# find backups -maxdepth 1 -type f -print
backups/R1_config.2026-12-06@09:41:18
backups/R2_config.2026-12-06@09:41:17
backups/R3_config.2026-12-06@09:41:19
```

```
NetworkAutomationTool:~/ansible-lab# ls -lh backups
total 12K    
-rw-r--r--    1 root     root        1.9K Dec  6 09:41 R1_config.2026-12-06@09:41:18
-rw-r--r--    1 root     root        1.4K Dec  6 09:41 R2_config.2026-12-06@09:41:17
-rw-r--r--    1 root     root        1.4K Dec  6 09:41 R3_config.2026-12-06@09:41:19
```

```
NetworkAutomationTool:~/ansible-lab# cat > configure-interfaces.yml <<'EOF'
---
- name: Configure interfaces on branch routers
  hosts: branches
  gather_facts: false

  vars:
    branch_interfaces:
      R2:
        - interface: FastEthernet0/0
          description: MANAGEMENT_TO_SWITCH1
          ip_address: 192.168.121.4
        - interface: FastEthernet0/1
          description: LAN_TO_SWITCH2
          ip_address: 192.168.20.1

      R3:
        - interface: FastEthernet0/0
EOF     var: interface_results.stdout_linesonfigname] }}".0"backup.backup_path }
```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini configure-interfaces.yml --ask-pass
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
SSH password: 

PLAY [Configure interfaces on branch routers] **********************************

TASK [Backup router configuration before changes] ******************************
changed: [R2]
changed: [R3]

TASK [Display pre-change backup location] **************************************
ok: [R2] => {
    "msg": "R2 backup: /root/ansible-lab/backups/R2_config.2026-12-06@09:43:54"
}
ok: [R3] => {
    "msg": "R3 backup: /root/ansible-lab/backups/R3_config.2026-12-06@09:43:54"
}

TASK [Configure router interfaces] *********************************************
changed: [R3] => (item=FastEthernet0/0)
changed: [R2] => (item=FastEthernet0/0)
changed: [R3] => (item=FastEthernet0/1)
[WARNING]: To ensure idempotency and correct diff the input configuration lines
should be similar to how they appear if present in the running configuration on
device
changed: [R2] => (item=FastEthernet0/1)

TASK [Save configuration to startup-config] ************************************
changed: [R2]
changed: [R3]

TASK [Verify interface configuration] ******************************************
ok: [R2]
ok: [R3]

TASK [Display interface verification] ******************************************
ok: [R3] => {
    "interface_results.stdout_lines": [
        [
            "Interface                  IP-Address      OK? Method Status                Protocol",
            "FastEthernet0/0            192.168.121.5   YES manual up                    up      ",
            "FastEthernet0/1            192.168.30.1    YES manual up                    up"
        ]
    ]
}
ok: [R2] => {
    "interface_results.stdout_lines": [
        [
            "Interface                  IP-Address      OK? Method Status                Protocol",
            "FastEthernet0/0            192.168.121.4   YES manual up                    up      ",
            "FastEthernet0/1            192.168.20.1    YES manual up                    up"
        ]
    ]
}

PLAY RECAP *********************************************************************
R2                         : ok=6    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R3                         : ok=6    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
```

```
NetworkAutomationTool:~/ansible-lab# cat > configure-dhcp.yml <<'EOF'
---
- name: Configure DHCP on branch routers
  hosts: branches
  gather_facts: false

  vars:
    branch_dhcp:
      R2:
        pool_name: R2-LAN
        network: 192.168.20.0
        gateway: 192.168.20.1
        excluded_start: 192.168.20.1
        excluded_end: 192.168.20.20

      R3:
        pool_name: R3-LAN
        network: 192.168.30.0
EOF     var: dhcp_results.stdout_lines resultsigtory_hostname].gateway }}".255.0
```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini configure-dhcp.yml --ask-pass
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
SSH password: 

PLAY [Configure DHCP on branch routers] ****************************************

TASK [Backup configuration before DHCP changes] ********************************
changed: [R2]
changed: [R3]

TASK [Exclude reserved DHCP addresses] *****************************************
[WARNING]: To ensure idempotency and correct diff the input configuration lines
should be similar to how they appear if present in the running configuration on
device
changed: [R3]
changed: [R2]

TASK [Configure DHCP pool] *****************************************************
changed: [R2]
changed: [R3]

TASK [Save configuration to startup-config] ************************************
changed: [R2]
changed: [R3]

TASK [Verify DHCP configuration] ***********************************************
ok: [R2]
ok: [R3]

TASK [Display DHCP and interface results] **************************************
ok: [R2] => {
    "dhcp_results.stdout_lines": [
        [
            "Pool R2-LAN :",
            " Utilization mark (high/low)    : 100 / 0",
            " Subnet size (first/next)       : 0 / 0 ",
            " Total addresses                : 254",
            " Leased addresses               : 0",
            " Pending event                  : none",
            " 1 subnet is currently in the pool :",
            " Current index        IP address range                    Leased addresses",
            " 192.168.20.1         192.168.20.1     - 192.168.20.254    0"
        ],
        [
            "Interface                  IP-Address      OK? Method Status                Protocol",
            "FastEthernet0/0            192.168.121.4   YES manual up                    up      ",
            "FastEthernet0/1            192.168.20.1    YES manual up                    up"
        ]
    ]
}
ok: [R3] => {
    "dhcp_results.stdout_lines": [
        [
            "Pool R3-LAN :",
            " Utilization mark (high/low)    : 100 / 0",
            " Subnet size (first/next)       : 0 / 0 ",
            " Total addresses                : 254",
            " Leased addresses               : 0",
            " Pending event                  : none",
            " 1 subnet is currently in the pool :",
            " Current index        IP address range                    Leased addresses",
            " 192.168.30.1         192.168.30.1     - 192.168.30.254    0"
        ],
        [
            "Interface                  IP-Address      OK? Method Status                Protocol",
            "FastEthernet0/0            192.168.121.5   YES manual up                    up      ",
            "FastEthernet0/1            192.168.30.1    YES manual up                    up"
        ]
    ]
}

PLAY RECAP *********************************************************************
R2                         : ok=6    changed=4    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R3                         : ok=6    changed=4    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
```

```
NetworkAutomationTool:~/ansible-lab# cat > configure-routing.yml <<'EOF'
---
- name: Configure static routing on all Cisco routers
  hosts: routers
  gather_facts: false

  vars:
    router_routes:
      R1:
        - destination: 192.168.20.0
          mask: 255.255.255.0
          next_hop: 192.168.121.4
        - destination: 192.168.30.0
          mask: 255.255.255.0
          next_hop: 192.168.121.5

      R2:
        - destination: 0.0.0.0
EOF     var: routing_results.stdout_lines-configem.next_hop }}" item.next_hop }}
```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini configure-routing.yml --ask-pass
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
SSH password: 

PLAY [Configure static routing on all Cisco routers] ***************************

TASK [Backup configuration before routing changes] *****************************
changed: [R2]
changed: [R3]
changed: [R1]

TASK [Configure static routes] *************************************************
changed: [R2] => (item=0.0.0.0 via 192.168.121.1)
[WARNING]: To ensure idempotency and correct diff the input configuration lines
should be similar to how they appear if present in the running configuration on
device
changed: [R3] => (item=0.0.0.0 via 192.168.121.1)
changed: [R1] => (item=192.168.20.0 via 192.168.121.4)
changed: [R1] => (item=192.168.30.0 via 192.168.121.5)

TASK [Save configuration to startup-config] ************************************
changed: [R2]
changed: [R3]
changed: [R1]

TASK [Retrieve routing table] **************************************************
ok: [R2]
ok: [R3]
ok: [R1]

TASK [Display routing verification] ********************************************
ok: [R1] => {
    "routing_results.stdout_lines": [
        [
            "Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP",
            "       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ",
            "       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2",
            "       E1 - OSPF external type 1, E2 - OSPF external type 2",
            "       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2",
            "       ia - IS-IS inter area, * - candidate default, U - per-user static route",
            "       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP",
            "       a - application route",
            "       + - replicated route, % - next hop override",
            "",
            "Gateway of last resort is 192.168.122.1 to network 0.0.0.0",
            "",
            "S*    0.0.0.0/0 [1/0] via 192.168.122.1",
            "S     192.168.20.0/24 [1/0] via 192.168.121.4",
            "S     192.168.30.0/24 [1/0] via 192.168.121.5",
            "      192.168.121.0/24 is variably subnetted, 2 subnets, 2 masks",
            "C        192.168.121.0/24 is directly connected, FastEthernet0/0",
            "L        192.168.121.1/32 is directly connected, FastEthernet0/0",
            "      192.168.122.0/24 is variably subnetted, 2 subnets, 2 masks",
            "C        192.168.122.0/24 is directly connected, FastEthernet0/1",
            "L        192.168.122.158/32 is directly connected, FastEthernet0/1"
        ]
    ]
}
ok: [R2] => {
    "routing_results.stdout_lines": [
        [
            "Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP",
            "       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ",
            "       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2",
            "       E1 - OSPF external type 1, E2 - OSPF external type 2",
            "       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2",
            "       ia - IS-IS inter area, * - candidate default, U - per-user static route",
            "       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP",
            "       a - application route",
            "       + - replicated route, % - next hop override",
            "",
            "Gateway of last resort is 192.168.121.1 to network 0.0.0.0",
            "",
            "S*    0.0.0.0/0 [1/0] via 192.168.121.1",
            "      192.168.20.0/24 is variably subnetted, 2 subnets, 2 masks",
            "C        192.168.20.0/24 is directly connected, FastEthernet0/1",
            "L        192.168.20.1/32 is directly connected, FastEthernet0/1",
            "      192.168.121.0/24 is variably subnetted, 2 subnets, 2 masks",
            "C        192.168.121.0/24 is directly connected, FastEthernet0/0",
            "L        192.168.121.4/32 is directly connected, FastEthernet0/0"
        ]
    ]
}
ok: [R3] => {
    "routing_results.stdout_lines": [
        [
            "Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP",
            "       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area ",
            "       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2",
            "       E1 - OSPF external type 1, E2 - OSPF external type 2",
            "       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2",
            "       ia - IS-IS inter area, * - candidate default, U - per-user static route",
            "       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP",
            "       a - application route",
            "       + - replicated route, % - next hop override",
            "",
            "Gateway of last resort is 192.168.121.1 to network 0.0.0.0",
            "",
            "S*    0.0.0.0/0 [1/0] via 192.168.121.1",
            "      192.168.30.0/24 is variably subnetted, 2 subnets, 2 masks",
            "C        192.168.30.0/24 is directly connected, FastEthernet0/1",
            "L        192.168.30.1/32 is directly connected, FastEthernet0/1",
            "      192.168.121.0/24 is variably subnetted, 2 subnets, 2 masks",
            "C        192.168.121.0/24 is directly connected, FastEthernet0/0",
            "L        192.168.121.5/32 is directly connected, FastEthernet0/0"
        ]
    ]
}

PLAY RECAP *********************************************************************
R1                         : ok=5    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R2                         : ok=5    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
R3                         : ok=5    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
```

```
NetworkAutomationTool:~/ansible-lab# cat > configure-nat.yml <<'EOF'
---
- name: Configure NAT for branch networks on R1
  hosts: core
  gather_facts: false

  tasks:
    - name: Backup R1 configuration before NAT changes
      cisco.ios.ios_config:
        backup: true
        backup_options:
          dir_path: "{{ playbook_dir }}/backups"

    - name: Add R2 and R3 branch networks to NAT ACL
      cisco.ios.ios_config:
        lines:
          - access-list 1 permit 192.168.20.0 0.0.0.255
EOF     var: nat_results.stdout_lineserification0.0.255
```

```
NetworkAutomationTool:~/ansible-lab# ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
ansible-playbook -i inventory.ini configure-nat.yml --ask-pass
[DEPRECATION WARNING]: [defaults]collections_paths option. Reason: does not fit
 var naming standard, use the singular form collections_path instead 
Alternatives: none. This feature will be removed in version 2.19. Deprecation 
warnings can be disabled by setting deprecation_warnings=False in ansible.cfg.
[DEPRECATION WARNING]: PARAMIKO_LOOK_FOR_KEYS option. Reason: This option was 
moved to the plugin itself Alternatives: Use the option from the plugin itself.
 This feature will be removed in version 2.20. Deprecation warnings can be 
disabled by setting deprecation_warnings=False in ansible.cfg.
SSH password: 

PLAY [Configure NAT for branch networks on R1] *********************************

TASK [Backup R1 configuration before NAT changes] ******************************
changed: [R1]

TASK [Add R2 and R3 branch networks to NAT ACL] ********************************
[WARNING]: To ensure idempotency and correct diff the input configuration lines
should be similar to how they appear if present in the running configuration on
device
changed: [R1]

TASK [Save R1 configuration] ***************************************************
changed: [R1]

TASK [Verify NAT access list] **************************************************
ok: [R1]

TASK [Display NAT and routing verification] ************************************
ok: [R1] => {
    "nat_results.stdout_lines": [
        [
            "Standard IP access list 1",
            "    10 permit 192.168.121.0, wildcard bits 0.0.0.255",
            "    20 permit 192.168.20.0, wildcard bits 0.0.0.255",
            "    30 permit 192.168.30.0, wildcard bits 0.0.0.255"
        ],
        [
            "Total active translations: 0 (0 static, 0 dynamic; 0 extended)",
            "Peak translations: 0",
            "Outside interfaces:",
            "  FastEthernet0/1",
            "Inside interfaces: ",
            "  FastEthernet0/0",
            "Hits: 0  Misses: 0",
            "CEF Translated packets: 0, CEF Punted packets: 0",
            "Expired translations: 0",
            "Dynamic mappings:",
            "-- Inside Source",
            "[Id: 1] access-list 1 interface FastEthernet0/1 refcount 0",
            "",
            "Total doors: 0",
            "Appl doors: 0",
            "Normal doors: 0",
            "Queued Packets: 0"
        ],
        [
            "Routing entry for 192.168.20.0/24",
            "  Known via \"static\", distance 1, metric 0",
            "  Routing Descriptor Blocks:",
            "  * 192.168.121.4",
            "      Route metric is 0, traffic share count is 1"
        ],
        [
            "Routing entry for 192.168.30.0/24",
            "  Known via \"static\", distance 1, metric 0",
            "  Routing Descriptor Blocks:",
            "  * 192.168.121.5",
            "      Route metric is 0, traffic share count is 1"
        ]
    ]
}

PLAY RECAP *********************************************************************
R1                         : ok=5    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   

```
