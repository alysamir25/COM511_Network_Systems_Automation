**PROJECT:** GNS3 + Cisco IOS + Ansible Network Automation Lab
**DOCUMENT TYPE:** Complete technical record, troubleshooting guide and continuation handover
**CURRENT STAGE:** First successful Ansible-driven Cisco router configuration
**ENVIRONMENT:** Windows 11 host, Vagrant-managed Ubuntu 24.04 VM, GNS3 2.2.61, Docker and Cisco IOS 15.3
**LAST UPDATED:** 4 December 2026

======================================================================
1. PROJECT PURPOSE AND OBJECTIVES
======================================================================

The purpose of this project is to learn and demonstrate network automation using Ansible to configure Cisco routers inside GNS3.

The intended learning objectives are:

1. Build a virtual network in GNS3.
2. Configure Cisco IOS routing, DHCP and NAT.
3. Connect Linux Docker guests to the virtual network.
4. Deploy an Ansible automation controller inside GNS3.
5. Establish SSH connectivity between Ansible and Cisco IOS.
6. Configure Ansible inventories and playbooks.
7. Retrieve Cisco router information automatically.
8. Change Cisco router configuration using Ansible.
9. Test Ansible idempotency.
10. Progress towards more advanced network automation, including interface configuration, DHCP, routing, configuration backups and multi-router management.

Suggested topology includes:
- Cisco routers.
- Ethernet switch.
- Ubuntu Docker guest.
- Network Automation appliance.


======================================================================
2. ENVIRONMENT AND CONFIRMED TECHNOLOGY STACK
======================================================================

HOST COMPUTER
- Windows 11.
- GNS3 environment managed through Vagrant (LXQT Desktop) and VirtualBox.
- Ubuntu VM running inside the virtualised environment.

UBUNTU VM
- Ubuntu 24.04.5 LTS.
- Architecture: x86_64.
- GNS3 server version: 2.2.61.
- Docker Engine: 29.10.1.
- Docker Compose: 5.8.1.
- Kernel: 6.8.0-86-generic.
- Linux user: vagrant.
- Docker service: docker.service.
- GNS3 server port: 3080.
- GNS3 server configuration:
  /home/vagrant/.config/GNS3/2.2/gns3_server.conf
- GNS3 server log:
  /home/vagrant/.config/GNS3/2.2/gns3_server.log

VM RESOURCES OBSERVED
- CPUs: 1.
- Memory: approximately 3.823 GiB.
- Disk: 31 GB.
- Previously observed available disk space: 12 GB.
- Disk usage: 60%.
- Inode usage: 29%.

These resource limitations matter when running several Docker containers simultaneously.

**DOCKER IMAGES**

Original image:
  adosztal/network_automation:latest

Replacement image:
  breizhlandocker/network_automation:latest

Ubuntu guest image:
  gns3/ubuntu:resolute

FINAL ANSIBLE CONTROLLER
The successful newer controller was named:
  NetworkAutomationTool

Its software versions were:

- Alpine Linux 3.19.7.
- Python 3.11.13.
- Ansible Core 2.18.6.
- Jinja 3.1.6.
- cisco.ios 9.2.0.
- ansible.netcommon 7.2.0.
- Paramiko 3.4.0.

The following Python SSH libraries were initially absent:
- Paramiko.
- ansible-pylibssh.

Paramiko was subsequently installed and confirmed working.

The controller is using the Paramiko backend for Ansible network_cli.

**IMPORTANT:**
The controller is an Alpine Linux container, not Ubuntu. Its package manager is apk, not apt.


======================================================================
3. FINAL NETWORK TOPOLOGY
======================================================================

The existing topology was restored and extended.

Logical layout:

                     NAT1
                       |
                       |
                      R1
                       |
                       |
             R3 ---- Switch1 ---- R2
                       |
         +-------------+-------------+
         |             |             |
        PC1        Ubuntu Guest   Network Automation
                                  Ansible Controller


GNS3 COMPONENTS

1. PC1
   - VPCS device.
   - Used to test DHCP, LAN connectivity and internet connectivity.

2. Switch1
   - Connects the LAN devices.

3. R1
   - Cisco 7206VXR virtual router.
   - Provides LAN gateway.
   - Provides DHCP.
   - Performs NAT/PAT.
   - Provides SSH access for Ansible.

4. Ubuntu Docker Guest
   - Used as a Linux test machine.
   - Connected to Switch1.
   - Configured with a static IPv4 address.

5. Network Automation
   - Ansible controller running inside Docker.
   - Connected to Switch1.
   - Uses SSH to configure R1.

6. NAT1
   - Provides upstream internet connectivity to R1.
   
 7. R2 and R3
	- Test Ansible playbooks on.


======================================================================
4. IP ADDRESSING PLAN AND VERIFIED ADDRESSES
======================================================================

LAN NETWORK:
192.168.121.0/24

| Device | Interface | IPv4 address | Allocation |
|--------|-----------|--------------|------------|
| R1 | FastEthernet0/0 | 192.168.121.1 | Static |
| PC1 | Ethernet | 192.168.121.2 | DHCP |
| Network Automation | eth0 | 192.168.121.3 | DHCP lease |
| Ubuntu Docker Guest | eth0 | 192.168.121.10 | Static |

WAN NETWORK:
192.168.122.0/24

| Device | Address |
|--------|---------|
| R1 FastEthernet0/1 | 192.168.122.158 |
| NAT1 gateway | 192.168.122.1 |

DEFAULT ROUTE:
192.168.122.1

DNS:
8.8.8.8

IMPORTANT ADDRESSING NOTE:

The Network Automation controller received 192.168.121.3 through DHCP.

This address was observed and successfully tested, but it has not been made permanent through a DHCP reservation or a static configuration.

The R1 DHCP configuration excludes:
- 192.168.121.1
- 192.168.121.10

It does not explicitly exclude 192.168.121.3.

For a more reliable permanent lab configuration, reserve .3 for the Ansible controller or configure a static address outside the DHCP allocation range.

Do not assume that its current DHCP lease will always remain unchanged.


======================================================================
5. RESTORATION OF CISCO R1 CONFIGURATION
======================================================================

INITIAL PROBLEM:

When checking the router, its previous working configuration had disappeared.

Initial command:

  ```
  show ip interface brief
  ```

Output showed:

  ```
  FastEthernet0/0  unassigned  administratively down
  FastEthernet0/1  unassigned  administratively down
  ```

Additional commands:

  ```
  show ip dhcp pool
  show ip dhcp binding
  ```

Both showed that DHCP was not configured and no leases existed.

The running configuration was inspected:

  ```
  show running-config
  ```

It showed:

  ```
  interface FastEthernet0/0
   no ip address
   shutdown

  interface FastEthernet0/1
   no ip address
   shutdown
  ```

The startup configuration was also checked:

  ```
  show startup-config
  ```

It contained only a minimal configuration.

**CONCLUSION:**
The previous working router configuration could not be recovered from either the running configuration or startup configuration.

The network was rebuilt.

--------------------------------------------------
5.1 ROUTER RESTORATION COMMANDS
--------------------------------------------------

These commands restored the LAN interface.

  ```
  configure terminal

  interface FastEthernet0/0
   description LAN_TO_SWITCH1
   ip address 192.168.121.1 255.255.255.0
   ip nat inside
   no shutdown
   exit
  ```

**Explanation:**
- Assigns the LAN gateway address.
- Enables NAT inside on the LAN interface.
- Activates the interface.

WAN configuration:

  ```
  interface FastEthernet0/1
   description WAN_TO_NAT1
   ip address dhcp
   ip nat outside
   no shutdown
   exit
  ```
**Explanation:**
- Obtains the WAN address automatically from NAT1.
- Marks the interface as the NAT outside interface.
- Activates the interface.

DHCP exclusions:

  ```
  ip dhcp excluded-address 192.168.121.1
  ip dhcp excluded-address 192.168.121.10
  ```

**Explanation:**
Prevents DHCP from assigning the router gateway address or the static address assigned to the Ubuntu Docker guest.

DHCP pool:

  ```
  ip dhcp pool GNS3-LAN
   network 192.168.121.0 255.255.255.0
   default-router 192.168.121.1
   dns-server 8.8.8.8
   exit
  ```

**Explanation:**
Configures R1 to allocate addresses to devices connected to the LAN.

NAT access list:

  ```
  access-list 1 permit 192.168.121.0 0.0.0.255
  ```

**Explanation:**
Identifies the internal LAN addresses permitted to use NAT.

NAT overload:

  ```
  ip nat inside source list 1 interface FastEthernet0/1 overload
  ```

**Explanation:**
Enables PAT so multiple internal devices can share the WAN interface address.

Default route:

  ```
  ip route 0.0.0.0 0.0.0.0 192.168.122.1
  ```

**Explanation:**
Sends traffic for destinations not known locally to the NAT1 gateway.

Finish:

  `end`

--------------------------------------------------
5.2 ROUTER VERIFICATION COMMANDS
--------------------------------------------------

The following commands were used:

  ```
  show ip interface brief
  ```

Purpose:
Checks interface addresses and operational status.

  ```
  show ip dhcp pool
  ```

Purpose:
Checks the DHCP pool configuration and utilisation.

  ```
  show ip route
  ```

Purpose:
Checks connected networks and default routes.

  ```
  show ip nat statistics
  ```

Purpose:
Checks NAT configuration, active translations and packet counters.

VERIFIED RESULTS:

```
FastEthernet0/0:
  192.168.121.1
  up/up

FastEthernet0/1:
  192.168.122.158
  up/up

DHCP:
  Pool GNS3-LAN
  Network 192.168.121.0/24

Default route:
  S* 0.0.0.0/0 via 192.168.122.1

NAT:
  Inside: FastEthernet0/0
  Outside: FastEthernet0/1
  ACL: 1
```

The NAT translation count initially showed zero because no successful LAN-to-WAN traffic had yet been generated.

--------------------------------------------------
5.3 INITIAL PC1 DHCP PROBLEM
--------------------------------------------------

PC1 initially had:

  IP/MASK: 0.0.0.0/0
  GATEWAY: 0.0.0.0

Command used inside PC1:

  `ip dhcp`

Result:

  DDORA IP 192.168.121.2/24
  GW 192.168.121.1

Verification:

  `show ip`

Result:
- IP: 192.168.121.2/24
- Gateway: 192.168.121.1
- DNS: 8.8.8.8
- DHCP server: 192.168.121.1

DHCP was confirmed working.

--------------------------------------------------
5.4 PC1 CONNECTIVITY TESTS
--------------------------------------------------

Inside PC1:

  `ping 192.168.121.1`

Result:
Successful.

  `ping 8.8.8.8`

Result:
Successful.

  `ping google.com`

Result:
Successful DNS resolution and ping responses.

This confirmed:
- LAN connectivity.
- DHCP.
- Default gateway.
- NAT/PAT.
- Internet connectivity.
- DNS resolution.

The user also tested R1:

  ```
  ping 192.168.122.1
  ping 8.8.8.8
  ```

Both succeeded.

The following R1 test failed:

  `ping google.com`

Output:
  Translating "google.com"
  % Unrecognized host or address, or protocol not running.

This was not evidence of a general DNS failure on the LAN. The router configuration contained:

  no ip domain lookup

PC1 subsequently demonstrated successful DNS resolution.

--------------------------------------------------
5.5 SAVE INITIAL ROUTER CONFIGURATION
--------------------------------------------------

Command:

  `copy running-config startup-config`

Result:
Successful.

IMPORTANT:
This save occurred BEFORE the later Ansible hostname change.

Therefore, the current running hostname is R1-ANSIBLE, but the startup configuration may still contain the previous hostname R1.

A further save to startup-config is required after verifying the hostname and idempotency test.


======================================================================
6. UBUNTU DOCKER GUEST CONFIGURATION
======================================================================

INITIAL PROBLEM:

The Ubuntu Docker Guest started successfully, but had no IPv4 configuration.

Initial commands:

  ```
  ip -br addr

  ip route
  ```

Observed:
- eth0 existed.
- No IPv4 address.
- No default route.
- Only IPv6 link-local addressing.

DHCP client checks:

  ```
  command -v dhclient
  command -v udhcpc
  ```

Neither was available.

The Ubuntu Docker Guest was therefore configured manually.

--------------------------------------------------
6.1 UBUNTU STATIC ADDRESS COMMANDS
--------------------------------------------------

Inside the Ubuntu Docker Guest console:

  `ip addr add 192.168.121.10/24 dev eth0`

Purpose:
Assigns the static IPv4 address.

  `ip route replace default via 192.168.121.1`

Purpose:
Configures the default gateway.

  `printf 'nameserver 8.8.8.8\n' > /etc/resolv.conf`

Purpose:
Configures DNS resolution.

Verification commands:

  ```
  ip -br addr

  ip route
  ```

Connectivity:

  `ping -c 4 192.168.121.1`

  `ping -c 4 8.8.8.8`

  `ping -c 4 google.com`

ALL THREE TESTS SUCCEEDED.

Verified:
- Ubuntu address: 192.168.121.10/24.
- Gateway: 192.168.121.1.
- Internet access.
- DNS resolution.

The configuration was applied using runtime commands. Its persistence across container recreation or restart has not been established.

For a future restart, verify whether the GNS3 Docker node retains the configuration. If not, make the configuration persistent through the appropriate container startup mechanism.


======================================================================
7. GNS3 PROJECT 403 FORBIDDEN ERROR
======================================================================

INITIAL ERROR:

When opening the existing GNS3 project:

  Error transferring http://admin@localhost:3080/v2/projects/load
  - server replied: Forbidden (localhost:3080)

The previous helper suspected:

  `protect_path_traversal = True`

It suggested disabling path protection.

THIS WAS NOT CHANGED.

Further investigation identified an issue with how the GNS3 server was started.

--------------------------------------------------
7.1 GNS3 PROCESS DIAGNOSTICS
--------------------------------------------------

Commands:

  ```
  pgrep -af gns3server
  ```

Purpose:
Identifies running GNS3 server processes.

  ```
  find ~/.config/GNS3 -type f -name '*server*.log' -print
  ```

Purpose:
Locates the server logs.

  ```
  LOG=$(find ~/.config/GNS3 -type f -name '*server*.log' -print -quit)
  if [ -n "$LOG" ]; then
      tail -n 100 "$LOG"
  else
      echo "No GNS3 server log found"
  fi
  ```

Purpose:
Displays the server startup and connection history.

  ```
  sudo ss -ltnp | grep ':3080'
  ```

Purpose:
Checks whether GNS3 is listening on its API port.

Initial process:

  /usr/bin/gns3server --daemon

The server was running without the explicit local-mode argument.

The following configuration was inspected:

  ```
  ps -ww -p 4283 -o pid,ppid,user,args

  tr '\0' ' ' < /proc/4283/cmdline

  grep -nE '^\[Server\]|^[[:space:]]*(local|projects_path|protect_path_traversal|host|port)[[:space:]]*=' \
  ~/.config/GNS3/2.2/gns3_server.conf

  tail -n 30 ~/.config/GNS3/2.2/gns3_server.log
  ```

Important findings:
- Config file under /home/vagrant.
- Projects directory:
  /home/vagrant/GNS3/projects
- Server was running under vagrant.
- Existing logs showed local mode enabled in a previous session.
- PID 4283 was not necessarily the same process as the earlier logged PID 4208.

--------------------------------------------------
7.2 SYSTEM SERVICE ISSUE
--------------------------------------------------

The system service was checked:

  ```
  sudo systemctl status gns3 --no-pager
  ```

It was inactive.

The system service had previously attempted to run:

  ```
  /usr/bin/gns3server --log /var/log/gns3/gns3.log --pid /run/gns3/gns3.pid --daemon
  ```

The logs included:

  No configuration file could be found or read

This indicated that the system service was not using the same configuration context as the vagrant user.

The system service was not used for the final solution.

--------------------------------------------------
7.3 SUCCESSFUL 403 FIX
--------------------------------------------------

The GNS3 graphical application's Setup Wizard was used.

Selected:
  Run appliances on my local computer

Server:
  /usr/bin/gns3server

Host:
  127.0.0.1

Port:
  3080

After completing the wizard, the process became:

  ```
  /usr/share/gns3/gns3-server/bin/python /usr/bin/gns3server --local --log=/home/vagrant/.config/GNS3/2.2/gns3_server.log --pid=/home/vagrant/.config/GNS3/2.2/gns3_server.pid
  ```
  
Verification:

  ```
  pgrep -af gns3server

  sudo ss -ltnp | grep ':3080'
  ```

Successful output showed:

  ```
  gns3server --local

  LISTEN 127.0.0.1:3080
  ```

The existing project then opened successfully.

ROOT CAUSE:
The previous server startup method was not correctly establishing the local GNS3 server configuration for project loading.

FIX:
Use the GNS3 Setup Wizard and local server mode.

DO NOT:
- Disable protect_path_traversal without a demonstrated reason.
- Start a second GNS3 server on port 3080.
- Use the system gns3.service as a replacement for the working user-level setup without investigating its configuration.


======================================================================
8. DOCKER AND GNS3 NETWORK AUTOMATION APPLIANCE PROBLEM
======================================================================

This was the longest troubleshooting section.

INITIAL PROBLEM:

The Network Automation Docker template could be added to GNS3, but dragging it into the topology failed.

The Ubuntu Docker Guest worked, but Network Automation did not.

--------------------------------------------------
8.1 DOCKER HEALTH CHECKS
--------------------------------------------------

Commands:

  ```
  sudo systemctl status docker
  ```

Purpose:
Checks whether Docker is running.

Result:
Active and running.

  ```
  docker --version
  ```

Result:
Docker version 29.10.1.

  ```
  sudo docker info
  ```

Purpose:
Checks Docker daemon and server configuration.

Important output:
- 0 initial containers.
- 2 downloaded images.
- Docker storage driver: overlayfs.
- Docker server version: 29.10.1.
- Operating system: Ubuntu 24.04.5.
- Memory: approximately 3.823 GiB.
- CPUs: 1.

  ```
  sudo docker ps -a
  ```

Purpose:
Lists all containers, including stopped containers.

  ```
  sudo docker images
  ```

Purpose:
Lists downloaded Docker images.

  ```
  docker info
  ```

Purpose:
Checks whether the normal vagrant user can use Docker without sudo.

Result:
Successful.

**CONCLUSION:**
Docker was working, and the vagrant user had the necessary access.

No Docker permission changes were required.

--------------------------------------------------
8.2 GNS3 LOG INVESTIGATION
--------------------------------------------------

Command:

  ```
  tail -F ~/.config/GNS3/2.2/gns3_server.log
  ```

Purpose:
Watches the server log while attempting to create a Docker appliance.

An important error appeared:

  `DockerError: Docker timeout POST containers/create`

The request was:

  POST containers/create?name=GNS3.NetworkAutomation...

The operation timed out after approximately five minutes.

This established that GNS3 could not complete the Docker container-creation operation in time.

--------------------------------------------------
8.3 ORIGINAL NETWORK AUTOMATION IMAGE
--------------------------------------------------

Image:

  `adosztal/network_automation:latest`

Image inspection:

  ```
  docker image inspect adosztal/network_automation:latest
  ```

The important results were:

  Created: 2021-04-08

  Size: approximately 995 MB

  Architecture: amd64

  Volumes:
    /etc
    /root
    /usr

The image was several years old.

The declared /usr and /etc volumes were particularly suspicious because Docker normally performs initial directory copying when creating volumes.

--------------------------------------------------
8.4 DISK AND DOCKER STORAGE INVESTIGATION
--------------------------------------------------

Commands:

  ```
  df -h / /var/lib/docker
  ```

Purpose:
Checks available disk space.

Observed:
- 31 GB total.
- 18 GB used.
- 12 GB available.
- 60% usage.

  ```
  df -i / /var/lib/docker
  ```

Purpose:
Checks inode availability.

Observed:
- 29% inode usage.
- Approximately 1,460,028 inodes available.

Disk and inode exhaustion were therefore unlikely.

  ```
  docker system df
  ```

Purpose:
Checks Docker storage usage.

PROBLEM:
The command hung and was interrupted with Ctrl+C.

Docker logs subsequently showed:

  request cancelled by client
  error="context canceled"
  request-url=/v1.57/system/df
  status=499

Also:

  Failed to determine size of volume
  error="context canceled"

These 499 messages followed cancellation of the Docker storage request. They do not prove that Docker itself had failed.

--------------------------------------------------
8.5 DIRECT DOCKER CREATION TEST
--------------------------------------------------

The key diagnostic was to create a container without involving GNS3.

Command:

  ```
  timeout 60s docker create \
    --name na-create-probe \
    --network none \
    adosztal/network_automation:latest
  ```

Result:

  Exit status: 124

Meaning:
Container creation did not complete within 60 seconds.

This demonstrated that the original image caused a Docker-level creation delay, not just a GNS3 interface problem.

--------------------------------------------------
8.6 COMPARE WITH UBUNTU IMAGE
--------------------------------------------------

Commands:

  ```
  docker image inspect gns3/ubuntu:resolute \
    --format 'Volumes={{json .Config.Volumes}}'
  ```

Result:

  Volumes={"/root":{}}

Direct test:

  timeout 30s docker create \
    --name ubuntu-create-probe-2 \
    --network none \
    gns3/ubuntu:resolute

Result:
- Container ID returned.
- Exit status 0.
- Container status Created.
- Creation completed within seconds.

This confirmed that ordinary Docker container creation was working.

--------------------------------------------------
8.7 TEST VOLUME-NOCOPY
--------------------------------------------------

The following test was run against the original image:

  ```
  timeout 60s docker create \
    --name na-nocopy-probe \
    --network none \
    --mount type=volume,dst=/etc,volume-nocopy \
    --mount type=volume,dst=/root,volume-nocopy \
    --mount type=volume,dst=/usr,volume-nocopy \
    adosztal/network_automation:latest
  ```

Result:

  Container ID returned.
  Exit status: 0.

IMPORTANT:
This was a diagnostic test only.

The /usr volume was deliberately left empty, which would hide the original image operating-system files if the container were started.

The container was NOT started.

**CONCLUSION:**
Disabling Docker's initial copying into the image-declared volumes allowed container creation to complete.

The image's volume-copying behaviour was therefore directly implicated in the delay.

This was a strong diagnostic finding, although the complete internal Docker performance cause was not independently established.

--------------------------------------------------
8.8 REPLACEMENT NETWORK AUTOMATION IMAGE
--------------------------------------------------

A newer community-maintained image was investigated:

  `breizhlandocker/network_automation:latest`

Downloaded using:

  ```
  docker pull breizhlandocker/network_automation:latest
  ```

Result:
Successful download.

Inspection:

  ```
  docker image inspect breizhlandocker/network_automation:latest \
    --format 'Size={{.Size}} Architecture={{.Architecture}} Volumes={{json .Config.Volumes}}'
  ```

Result:

  Architecture=amd64
  Volumes={"/root":{}}

Its image entrypoint and command were checked:

  ```
  docker image inspect breizhlandocker/network_automation:latest \
    --format 'Entrypoint={{json .Config.Entrypoint}} Cmd={{json .Config.Cmd}}'
  ```

Result:

  Entrypoint=["/usr/local/bin/entrypoint.sh"]
  Cmd=["bash","-i"]

The important difference was that the newer image declared only /root rather than /etc, /root and /usr.

Direct creation test:

  ```
  timeout 60s docker create \
    --name na-new-probe \
    --network none \
    breizhlandocker/network_automation:latest
  ```

Result:
- Container ID returned.
- Exit status 0.
- Container status Created.

This proved the new image could be created normally through Docker.

--------------------------------------------------
8.9 GNS3 TEMPLATE MISMATCH
--------------------------------------------------

A separate issue then appeared.

Even after the new image had been downloaded, GNS3-created containers continued to use:

  `adosztal/network_automation:latest`

This was established using:

  ```
  docker ps -a --no-trunc
  ```

And later:

  ```
  docker ps -a --format 'table {{.ID}}\t{{.Image}}\t{{.Names}}\t{{.Status}}'
  ```

Several GNS3 nodes named NetworkAutomationUpdated were still using the old image.

The user confirmed that the Network Automation Updated template's image field displayed:

  `breizhlandocker/network_automation:latest`

However, the existing GNS3 node attempts were still associated with the original image.

Rather than repeatedly editing the original template, a completely new GNS3 template was created.

New template:
  Ansible Controller Test / NetworkAutomationTool

The user eventually succeeded in launching the correct newer appliance.

PROOF:
The resulting console reported:

  NetworkAutomationTool

  Python 3.11.13

  ansible [core 2.18.6]

The earlier old image reported:
- Python 3.8.5.
- Ansible 2.9.6.

This version difference confirmed that the new environment was eventually being used.

IMPORTANT:
Do not assume all old template entries and failed containers have been removed. Some may still exist.

Before cleanup, inspect:

  ```
  docker ps -a --no-trunc
  ```

Never run docker system prune blindly.

======================================================================
9. NETWORK AUTOMATION CONTROLLER CONFIGURATION
======================================================================

The final Network Automation controller was started successfully.

Its hostname:

  NetworkAutomationTool

Its initial software versions:

  python3 --version

Result:
  Python 3.11.13

  ansible --version

Result:
  Ansible Core 2.18.6

The controller initially did not have an IPv4 address.

Command:

  ```
  ip -br addr
  ```

The command returned BusyBox usage information because the image uses a limited BusyBox ip utility. The -br output option was unsupported.

Correct commands:

  ```
  ip addr show

  ip link show
  ```

Results:
- lo interface.
- eth0 interface.
- eth0 was UP and LOWER_UP.
- No IPv4 address initially.
- No default route.

DHCP client checks:

  ```
  command -v udhcpc
  ```

Result:
  /sbin/udhcpc

  ```
  command -v dhclient
  ```

Result:
No dhclient installed.

The Alpine container uses BusyBox udhcpc.

--------------------------------------------------
9.1 OBTAIN DHCP ADDRESS
--------------------------------------------------

Command:

  ```
  udhcpc -i eth0 -q -n -t 5 -T 3
  ```

Explanation:
- -i eth0 selects the Ethernet interface.
- -q exits after a successful lease.
- -n exits if no address is obtained.
- -t 5 allows up to five attempts.
- -T 3 uses a three-second timeout between attempts.

Result:

  lease of 192.168.121.3 obtained from 192.168.121.1

Lease time:
86400 seconds.

The Ansible controller successfully obtained DHCP connectivity.

The user confirmed that the controller was pinging successfully.

======================================================================
10. SSH CONFIGURATION ON CISCO R1
======================================================================

SSH was required so Ansible could access Cisco IOS.

The following configuration was applied manually to R1.

  ```
  configure terminal

  ip domain-name gns3.lab

  username ansible privilege 15 secret `ansible`
  ```

IMPORTANT:
The actual password was chosen by the user and is not included in this document.

RSA key:

  ```
  ip ssh version 2

  crypto key generate rsa modulus 2048
  ```

The router generated an RSA key pair.

VTY configuration:

  ```
  line vty 0 4
   login local
   transport input ssh
   exec-timeout 10 0
   exit

  end
  ```

Explanation:
- login local uses the configured local username.
- transport input ssh restricts remote VTY access to SSH.
- exec-timeout 10 0 disconnects idle sessions after ten minutes.

Verification:

  `show ip ssh`

Result:

  SSH Enabled - version 2.0

  Authentication methods:
  publickey,keyboard-interactive,password

RSA verification:

  `show crypto key mypubkey rsa`

Result:
- R1.gns3.lab RSA key pair generated.
- Key type RSA.
- RSA key was present.

--------------------------------------------------
10.1 SSH HOST KEY COMPATIBILITY ISSUE
--------------------------------------------------

The Network Automation container initially attempted:

  ```
  ssh ansible@192.168.121.1
  ```

It failed with:

  Unable to negotiate with 192.168.121.1 port 22:
  no matching host key type found.
  Their offer: ssh-rsa

CAUSE:
The Cisco IOS device offered the legacy ssh-rsa host-key algorithm, which modern OpenSSH clients do not accept by default.

Successful manual SSH command:

  ```
  ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.1
  ```

This allowed the manual connection.

The user accepted the host key and successfully authenticated using the password configured on R1.

**IMPORTANT SECURITY NOTE:**
ssh-rsa uses a legacy SHA-1 signature algorithm.

The compatibility option was limited to the manual connection. Do not globally weaken SSH security on a production machine.

For this isolated Cisco IOS lab, the workaround was acceptable.

======================================================================
11. ANSIBLE COLLECTIONS AND PYTHON DEPENDENCIES
======================================================================

The controller already included many Ansible collections.

Command:

  ```
  ansible-galaxy collection list
  ```

Important versions:

  cisco.ios              9.2.0
  ansible.netcommon      7.2.0
  ansible.utils          5.1.2

The required Cisco IOS collection was present.

Python dependency check:

  ```
  python3 -c "import importlib.util; print('Paramiko:', bool(importlib.util.find_spec('paramiko'))); print('ansible_pylibssh:', bool(importlib.util.find_spec('ansible_pylibssh')))"
  ```

Initial result:

  Paramiko: False
  ansible_pylibssh: False

Neither SSH backend was initially installed.

--------------------------------------------------
11.1 PYTHON ENVIRONMENT MISMATCH
--------------------------------------------------

Pip was checked:

  ```
  python3 -m pip --version
  ```

Result:

  pip 23.3.1 from /root/venv/lib/python3.11/site-packages/pip

Python location:

  ```
  which python3

  python3 -c "import sys; print(sys.executable); print(sys.prefix)"
  ```

Result:

  /root/venv/bin/python3
  /root/venv

Ansible location:

  `which ansible`

Result:

  /usr/bin/ansible

Ansible shebang:

  `head -n 1 /usr/bin/ansible`

Result:

  #!/usr/bin/python3

Check system Python pip:

  `/usr/bin/python3 -m pip --version`

Result:

  /usr/bin/python3: No module named pip

The important issue was that pip was available inside the virtual environment, whereas Ansible ran using the system Python.

Installing a dependency into the wrong environment could make it invisible to Ansible.

--------------------------------------------------
11.2 IDENTIFY ALPINE LINUX
--------------------------------------------------

Commands:

  ```
  cat /etc/os-release

  /usr/bin/python3 --version

  python3 --version

  command -v apt-get

  command -v apk

  command -v dnf
  ```

Result:

  Alpine Linux 3.19.7

  Python 3.11.13

  /sbin/apk

The container uses Alpine's apk package manager.

It is not an Ubuntu/Debian environment.

Therefore, apt-get must not be used in this container.

--------------------------------------------------
11.3 INSTALL PARAMIKO
--------------------------------------------------

The chosen SSH backend was Paramiko.

Package installation command:

  ```
  apk add --no-cache py3-paramiko
  ```

This command installs Paramiko into the Alpine system Python environment.

Verification:

  ```
  /usr/bin/python3 -c "import paramiko; print(paramiko.__version__)"
  ```

Result:

  3.4.0

Ansible collection verification:

  ```
  ansible-galaxy collection list cisco.ios
  ```

Result:

  cisco.ios 9.2.0

The SSH library and collection were confirmed available.

The Ansible controller is now using:

  ```
  ansible_connection=ansible.netcommon.network_cli

  ansible_network_cli_ssh_type=paramiko
  ```

======================================================================
12. ANSIBLE PROJECT FILES
======================================================================

The project directory was created inside NetworkAutomationTool:

  `/root/ansible-lab`

Command:

  ```
  mkdir -p ~/ansible-lab
  cd ~/ansible-lab
  ```

The following files were created:

  `inventory.ini`

  `check-router.yml`

  `configure-router.yml`

--------------------------------------------------
12.1 INVENTORY FILE
--------------------------------------------------

Created with:

  ```
  cat > inventory.ini <<'EOF'
  [routers]
  R1 ansible_host=192.168.121.1

  [routers:vars]
  ansible_connection=ansible.netcommon.network_cli
  ansible_network_os=cisco.ios.ios
  ansible_user=ansible
  ansible_network_cli_ssh_type=paramiko
  EOF
  ```

PURPOSE:

[routers]
Defines the router group.

R1 ansible_host:
Identifies the actual management IP address.

ansible_connection:
Uses Ansible's network CLI connection.

ansible_network_os:
Selects the Cisco IOS platform.

ansible_user:
Uses the local Cisco account named ansible.

ansible_network_cli_ssh_type:
Uses Paramiko as the SSH backend.

PASSWORD:
The router password is not stored in this inventory.

It is entered interactively when executing a playbook with --ask-pass.


======================================================================
13. FIRST ANSIBLE PLAYBOOK: READ-ONLY ROUTER TEST
======================================================================

File:
  ```
  /root/ansible-lab/check-router.yml
  ```

Created using:

  ```
  cat > check-router.yml <<'EOF'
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

PURPOSE:

Task 1:
  cisco.ios.ios_command

Executes read-only Cisco IOS commands.

Commands executed:
- show version
- show ip interface brief

register:
Stores command output in a variable.

debug:
Displays the results.

No configuration changes are made.

--------------------------------------------------
13.1 FIRST ANSIBLE EXECUTION FAILED
--------------------------------------------------

Initial command:

  ```
  ansible-playbook -i inventory.ini check-router.yml --ask-pass -vv
  ```

Result:

  fatal: [R1]: FAILED!
  Failed to authenticate:
  Authentication failed: transport shut down or saw EOF

The user had already successfully logged into Cisco R1 manually through SSH.

The failure was therefore investigated as an Ansible/Paramiko authentication behaviour issue.

--------------------------------------------------
13.2 SUCCESSFUL SSH PARAMIKO WORKAROUND
--------------------------------------------------

Command:

  ```
  ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
  ansible-playbook -i inventory.ini check-router.yml --ask-pass -vv
  ```

Explanation:
Disables automatic SSH key discovery for the command, allowing the SSH password supplied through --ask-pass to be used.

Result:

  ```
  TASK [Retrieve router information]
  ok: [R1]

  TASK [Display router information]
  ok: [R1]

  PLAY RECAP
  R1 : ok=2 changed=0 unreachable=0 failed=0
  ```

SUCCESS.

The output confirmed:

- Cisco IOS software.
- Router model Cisco 7206VXR.
- IOS version 15.3(3)XB12.
- FastEthernet0/0 at 192.168.121.1.
- FastEthernet0/1 at 192.168.122.158.
- Both interfaces operational.

This proved that Ansible could:
1. Resolve the router's IP.
2. Establish an SSH connection.
3. Authenticate.
4. Execute Cisco IOS commands.
5. Retrieve the output.

This was the first successful Ansible-to-Cisco automation test.


======================================================================
14. SECOND ANSIBLE PLAYBOOK: CONFIGURATION CHANGE
======================================================================

After the read-only test succeeded, the first actual configuration change was attempted.

File:
  ```
  /root/ansible-lab/configure-router.yml
  ```

Created using:

  ```
  cat > configure-router.yml <<'EOF'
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

PURPOSE:

Task 1:
  cisco.ios.ios_config

Changes the router hostname to R1-ANSIBLE.

Task 2:
  cisco.ios.ios_command

Reads the running configuration to verify the hostname.

Task 3:
  ansible.builtin.debug

Displays the hostname verification result.

--------------------------------------------------
14.1 EXECUTION
--------------------------------------------------

Command:

  ```
  ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
  ansible-playbook -i inventory.ini configure-router.yml --ask-pass
  ```

Result:

  ```
  TASK [Change router hostname]
  changed: [R1]

  TASK [Verify new hostname]
  ok: [R1]
  ```

The verification output was:

  hostname R1-ANSIBLE

PLAY RECAP:

  ```
  R1 : ok=3 changed=1 unreachable=0 failed=0
  ```

THIS WAS SUCCESSFUL.

The router hostname was changed remotely using Ansible.

IMPORTANT:
This changed the running configuration. The updated configuration has not yet been confirmed as saved to startup-config.

--------------------------------------------------
14.2 ANSIBLE WARNINGS
--------------------------------------------------

During execution, Ansible displayed:

  ```
  [DEPRECATION WARNING]: [defaults]collections_paths option
  ```

The warning relates to the configuration file:

  `/root/.ansible.cfg`

It recommends using:

  `collections_path`

instead of:

  `collections_paths`

Another warning appeared:

  ```
  PARAMIKO_LOOK_FOR_KEYS option.
  ```
  This option was moved to the plugin itself.

The environment variable workaround worked, but its use produced a deprecation warning.

These are not execution failures.

Do not spend time fixing these warnings before completing the working automation exercise.

They can be corrected later by updating the Ansible configuration and moving the Paramiko option to the plugin-level configuration supported by the installed Ansible version.

--------------------------------------------------
14.3 IOS_CONFIG WARNING
--------------------------------------------------

The playbook also displayed:

  To ensure idempotency and correct diff the input configuration lines
  should be similar to how they appear if present in the running
  configuration on device.

The configuration change still succeeded.

The next task is to verify idempotency by running the exact same playbook again.

EXPECTED RESULT:

  changed=0

If it reports changed=0, Ansible has confirmed that the desired hostname is already configured and no further changes are necessary.

This test HAS NOT YET BEEN PERFORMED.


======================================================================
15. ALL IMPORTANT TROUBLESHOOTING FINDINGS AND FIXES
======================================================================

**ISSUE 1:** GNS3 project returned 403 Forbidden.

Cause identified:
GNS3 server had been started without the proper local-mode configuration.

Fix:
Used GNS3 Setup Wizard and selected local computer.

Verification:
- Server command contained --local.
- Port 3080 was listening.
- Existing project opened successfully.

**ISSUE 2:** Docker access permission concerns.

Test:
  docker info

Result:
Worked without sudo.

Fix:
No permission change required.

**ISSUE 3:** Original Network Automation Docker container creation timeout.

Error:
  Docker timeout POST containers/create

Cause implicated:
Original image declared large persistent volumes:
- /etc
- /root
- /usr

Direct container creation timed out after 60 seconds.

Diagnostic:
Container creation with volume-nocopy succeeded.

Fix:
Use a newer Network Automation image with only /root declared as a volume.

**ISSUE 4:** GNS3 continued using the old image.

Evidence:
docker ps -a showed GNS3 nodes using adosztal/network_automation:latest.

Fix:
Create a separate new GNS3 Docker template from the newer locally downloaded image rather than continuing to reuse the old template.

**ISSUE 5:** Network Automation had no IP address.

Cause:
Container's eth0 had no IPv4 lease.

Fix:
  udhcpc -i eth0 -q -n -t 5 -T 3

Result:
192.168.121.3 obtained from R1.

**ISSUE 6:** Ubuntu Docker Guest had no IPv4 address.

Cause:
No DHCP client available.

Fix:
Static address configured manually:
192.168.121.10/24.

**ISSUE 7:** Old Ansible version.

Cause:
GNS3 initially used the old image, resulting in Python 3.8.5 and Ansible 2.9.6.

Fix:
New image and fresh GNS3 template.

Final verified versions:
Python 3.11.13 and Ansible Core 2.18.6.

**ISSUE 8:** Network Automation had no SSH backend.

Cause:
Neither Paramiko nor ansible-pylibssh installed.

Fix:
Install Alpine package:
  apk add --no-cache py3-paramiko

Verification:
  Paramiko 3.4.0.

**ISSUE 9:** SSH manual login initially failed.

Error:
  no matching host key type found. Their offer: ssh-rsa

Cause:
Legacy Cisco IOS SSH host-key algorithm.

Fix:
  ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.1

Result:
Manual SSH login successful.

**ISSUE 10:** Ansible authentication initially failed.

Error:
  Failed to authenticate:
  Authentication failed: transport shut down or saw EOF

Fix:
  ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False

Result:
Ansible successfully authenticated and executed Cisco IOS commands.

**ISSUE 11:** BusyBox rejected ip -br addr.

Cause:
Limited BusyBox ip implementation.

Fix:
  ip addr show

  ip link show

**ISSUE 12:** docker system df hung.

Cause:
Not conclusively established.

Docker reported cancelled requests while inspecting volume sizes.

Do not interpret the 499 messages as proof of a Docker daemon failure.


======================================================================
16. TEST RESULTS AND COMPLETION STATUS
======================================================================

| Component / Test | Result |
|------------------|--------|
| GNS3 server starts | PASS |
| GNS3 local mode | PASS |
| Existing GNS3 project opens | PASS |
| Docker service | PASS |
| Docker permissions | PASS |
| Ubuntu Docker Guest starts | PASS |
| Network Automation controller starts | PASS |
| PC1 receives DHCP | PASS |
| PC1 reaches R1 | PASS |
| PC1 reaches internet | PASS |
| PC1 DNS resolution | PASS |
| Ubuntu guest reaches R1 | PASS |
| Ubuntu guest reaches internet | PASS |
| Ubuntu guest DNS | PASS |
| Network Automation obtains DHCP | PASS |
| Network Automation reaches R1 | PASS |
| R1 SSH enabled | PASS |
| Manual SSH login | PASS |
| Paramiko installed | PASS |
| Cisco IOS collection available | PASS |
| Ansible read-only playbook | PASS |
| Ansible hostname change | PASS |
| Hostname verification | PASS |
| Ansible idempotency | NOT TESTED YET |
| Updated hostname saved to startup-config | NOT CONFIRMED |
| Ansible interface automation | NOT STARTED |
| Ansible DHCP automation | NOT STARTED |
| Ansible multi-router automation | NOT STARTED |

FIRST READ-ONLY PLAYBOOK:

  ```
  ok=2 changed=0 unreachable=0 failed=0
  ```

FIRST CONFIGURATION PLAYBOOK:

  ```
  ok=3 changed=1 unreachable=0 failed=0
  ```


======================================================================
17. CURRENT SECURITY AND CONFIGURATION STATUS
======================================================================

SSH:
- SSH version 2 enabled on R1.
- RSA 2048 key generated.
- Local username ansible configured.
- Password authentication used.
- VTY access restricted to SSH.
- Idle timeout configured to 10 minutes.

SSH HOST KEY:
- Cisco IOS uses legacy ssh-rsa.
- Manual compatibility option was required.
- This is a legacy protocol compatibility issue.
- Keep this setup isolated to the GNS3 lab.

PASSWORDS:
- Do not store the actual router password in this handover.
- Do not paste it into chat.
- Inventory currently specifies the username but does not contain the password.
- Password prompting is performed through --ask-pass.

ANSIBLE:
- SSH key discovery is disabled through an environment variable when running the playbooks.
- This creates a deprecation warning in Ansible Core 2.18.6.
- A permanent plugin-level configuration should be considered later.

GNS3:
- Local mode enabled.
- Server bound to 127.0.0.1:3080.
- Server logs previously warned that local mode allows clients full control over the filesystem.
- Keep the API restricted to the local machine.
- Do not expose port 3080 to an untrusted network.

DOCKER:
- Old and failed container attempts may remain.
- Do not blindly prune Docker resources.
- Preserve the running Ubuntu Docker Guest and working Ansible controller.

CISCO CONFIGURATION:
- Current running hostname: R1-ANSIBLE.
- Previous startup configuration was saved before the hostname change.
- A new save is required after testing.

No production deployment, external customer environment or production router has been involved. This is a virtual educational lab.


======================================================================
18. IMPORTANT COMMAND REFERENCE
======================================================================

This section collects frequently useful diagnostic and recovery commands.

--------------------------------------------------
A. CHECK GNS3
--------------------------------------------------

Check server process:

  ```
  pgrep -af gns3server
  ```

Check port:

  ```
  sudo ss -ltnp | grep ':3080'
  ```

Watch server logs:

  ```
  tail -F ~/.config/GNS3/2.2/gns3_server.log
  ```

Read recent logs:

  ```
  tail -n 100 ~/.config/GNS3/2.2/gns3_server.log
  ```

Check service:

  ```
  sudo systemctl status gns3 --no-pager
  ```

Do not start the separate system service unless its configuration has been investigated.

--------------------------------------------------
B. CHECK DOCKER
--------------------------------------------------

Check service:

  ```
  sudo systemctl status docker
  ```

Check version:

  ```
  docker --version
  ```

Check daemon:

  ```
  docker info
  ```

Show all containers:

  ```
  docker ps -a --no-trunc
  ```

Show running containers:

  ```
  docker ps
  ```

Show images:

  ```
  docker images
  ```

Inspect image volumes:

  ```
  docker image inspect IMAGE_NAME \
    --format 'Volumes={{json .Config.Volumes}}'
  ```

Check disk:

  ```
  df -h / /var/lib/docker
  ```

Check inodes:

  ```
  df -i / /var/lib/docker
  ```

Check Docker storage:

  ```
  docker system df
  ```

If docker system df hangs, inspect logs:

  ```
  sudo journalctl -u docker --since "30 minutes ago" --no-pager | tail -n 80
  ```

--------------------------------------------------
C. CHECK CISCO R1
--------------------------------------------------

  ```
  show running-config

  show startup-config

  show ip interface brief

  show ip route

  show ip dhcp pool

  show ip dhcp binding

  show ip nat statistics

  show ip ssh

  show crypto key mypubkey rsa

  show running-config | include hostname
  ```

Save configuration:

  ```
  copy running-config startup-config
  ```

--------------------------------------------------
D. CHECK LINUX NETWORKING
--------------------------------------------------

Use these commands inside Alpine/BusyBox containers:

  ```
  ip addr show

  ip link show

  ip route

  udhcpc -i eth0 -q -n -t 5 -T 3
  ```

Connectivity:

  ```
  ping -c 4 192.168.121.1

  ping -c 4 8.8.8.8

  ping -c 4 google.com
  ```

--------------------------------------------------
E. CHECK ANSIBLE
--------------------------------------------------

  ```
  ansible --version

  ansible-galaxy collection list

  ansible-galaxy collection list cisco.ios

  which python3

  which ansible

  python3 --version

  /usr/bin/python3 -c "import paramiko; print(paramiko.__version__)"

  python3 -m pip --version

  python3 -c "import importlib.util; print('Paramiko:', bool(importlib.util.find_spec('paramiko'))); print('ansible_pylibssh:', bool(importlib.util.find_spec('ansible_pylibssh')))"
  ```

Manual SSH:

  ```
  ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.1
  ```

Ansible read-only playbook:

  ```
  ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
  ansible-playbook -i inventory.ini check-router.yml --ask-pass
  ```

Ansible hostname configuration:

  ```
  ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
  ansible-playbook -i inventory.ini configure-router.yml --ask-pass
  ```


======================================================================
19. CURRENT FILE STRUCTURE INSIDE ANSIBLE CONTAINER
======================================================================

Directory:

  /root/ansible-lab/

Files:

  inventory.ini

  check-router.yml

  configure-router.yml

The files exist inside the Network Automation Docker container.

IMPORTANT:
The files may not survive container deletion or recreation unless they are stored in a persistent volume or mounted directory.

Before making major template or container changes, back up the lab directory.

Recommended backup command, when required:

  ```
  tar -czf /root/ansible-lab-backup.tar.gz /root/ansible-lab
  ```

This creates a compressed local backup inside the container. It does not copy it to the Windows host.

A future improvement should be to mount a persistent directory for Ansible playbooks and inventories.


======================================================================
20. UNRESOLVED ISSUES AND PRIORITIES
======================================================================

P0 - Nothing currently blocking the first working automation test.

P1 - CONFIRM ANSIBLE IDEMPOTENCY

The first hostname playbook run succeeded with:

  changed=1

The same playbook MUST be run again.

Expected:

  changed=0

This confirms that Ansible does not make unnecessary modifications once the intended configuration is present.

P1 - SAVE UPDATED CISCO CONFIGURATION

After confirming the hostname and successful idempotency test:

  copy running-config startup-config

This saves the new R1-ANSIBLE hostname and current router configuration.

P1 - MAKE ANSIBLE CONTROLLER IP STABLE

Current address:
192.168.121.3

Currently allocated through DHCP.

Configure a permanent address or DHCP reservation before relying on a long-lived inventory.

P2 - CLEAN OLD DOCKER ATTEMPTS

Earlier Docker listing contained stopped containers including:

  GNS3.NetworkAutomation-1
  GNS3.NetworkAutomation-2
  GNS3.NetworkAutomation-3
  GNS3.NetworkAutomation-4

  GNS3.NetworkAutomationUpdated-1
  GNS3.NetworkAutomationUpdated-2
  GNS3.NetworkAutomationUpdated-3
  GNS3.NetworkAutomationUpdated-4

  na-create-probe
  na-nocopy-probe
  na-new-probe
  ubuntu-create-probe-2

Some were associated with the original image and some were test containers.

Their current existence and ownership must be checked before cleanup.

Do not delete a container merely because it has Created status. Check whether GNS3 still references it.

P2 - CLEAN ANSIBLE DEPRECATION WARNINGS

Warnings:

  collections_paths

  PARAMIKO_LOOK_FOR_KEYS

The controller currently uses:

  /root/.ansible.cfg

A future cleanup should:
- Inspect the existing file.
- Replace the old plural collection path option with the supported singular option.
- Move the Paramiko key-discovery option to the correct plugin-level configuration for this installed Ansible version.
- Verify the playbook still works after the change.

Do not change the configuration blindly.

P2 - IMPROVE SSH COMPATIBILITY

Cisco IOS 15.3 in this image offers ssh-rsa.

For this educational lab, Paramiko works.

For future production environments, prefer modern SSH host-key algorithms and newer supported network equipment.

P2 - PERSIST UBUNTU DOCKER GUEST CONFIGURATION

The Ubuntu guest address was configured using runtime commands.

Test whether the settings survive container restart or recreation.

P3 - ANSIBLE PROJECT BACKUP

The playbooks currently reside inside the Docker container.

Set up a persistent directory or mounted volume for the Ansible lab files.

P3 - ADD MORE AUTOMATION EXERCISES

Potential next exercises:
- Configure interface descriptions.
- Configure IP addresses.
- Configure interface state.
- Change hostnames.
- Retrieve routing tables.
- Configure static routes.
- Configure DHCP pools.
- Retrieve interface status.
- Collect configuration backups.
- Automate multiple Cisco routers.
- Use Ansible variables and templates.
- Build reusable roles.
- Introduce Ansible Vault for encrypted credentials.


======================================================================
21. EXACT NEXT ACTION
======================================================================

CURRENT STATE:

Ansible has successfully changed R1's hostname to R1-ANSIBLE.

The playbook has only been executed once after the change.

The immediate next action is to test idempotency.

Inside NetworkAutomationTool:

  `cd ~/ansible-lab`
Run the same playbook again:

  ```
  ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
  ansible-playbook -i inventory.ini configure-router.yml --ask-pass
  ```

Enter the router password when prompted.

EXPECTED RESULT:

  ```
  TASK [Change router hostname]
  ok: [R1]

  TASK [Verify new hostname]
  ok: [R1]

  PLAY RECAP
  R1 : ok=3 changed=0 unreachable=0 failed=0
  ```

If it reports changed=0, idempotency is confirmed.

If it reports changed=1 again, investigate the IOS configuration format and module behaviour rather than immediately accepting repeated changes.

AFTER SUCCESSFUL IDEMPOTENCY TEST:

Open the Cisco R1 console and run:

  ```
  show running-config | include ^hostname
  ```

Expected:

  hostname R1-ANSIBLE

Then save:

  ```
  copy running-config startup-config
  ```

This ensures the hostname survives router reload.

Verify:

  ```
  show startup-config | include ^hostname
  ```

Expected:

  hostname R1-ANSIBLE


======================================================================
22. PROPOSED NEXT LEARNING STAGES
======================================================================

After the hostname exercise and persistence check are complete, proceed in this order.

**STAGE 1:** INTERFACE AUTOMATION

Use Ansible to retrieve and configure interface descriptions.

Example desired interface descriptions:

  FastEthernet0/0:
    description LAN_TO_SWITCH1

  FastEthernet0/1:
    description WAN_TO_NAT1

Verify the configuration using ios_command.

**STAGE 2:** INTERFACE CONFIGURATION

Automate:
- Interface IP addresses.
- Interface descriptions.
- no shutdown.
- Administrative shutdown when deliberately required.

Avoid accidentally interrupting the working management network.

**STAGE 3:** ROUTING AUTOMATION

Retrieve:
- show ip route
- show ip interface brief

Then configure a lab static route using ios_config.

**STAGE 4:** DHCP AUTOMATION

Retrieve the existing DHCP configuration, then create or modify a test pool through Ansible.

Do not remove the existing working GNS3-LAN pool.

**STAGE 5:** CONFIGURATION BACKUP

Use Ansible to retrieve and save the router's running configuration.

**STAGE 6:** MULTIPLE DEVICES

Introduce R2 or another Cisco router in GNS3.

Add it to inventory and run the same playbooks against both routers.

**STAGE 7:** REUSABLE AUTOMATION

Introduce:
- Group variables.
- Host variables.
- YAML variables.
- Jinja2 templates.
- Ansible roles.
- Tags.
- Conditionals.
- Handlers.
- Ansible Vault.

**STAGE 8:** NETWORK AUTOMATION PROJECT

Build a small repeatable network automation project that can:
- Discover devices.
- Retrieve configuration and operational status.
- Configure devices from central variables.
- Detect configuration differences.
- Apply approved changes.
- Verify the results.


======================================================================
23. FINAL PROJECT STATUS
======================================================================

IMPLEMENTED:
- GNS3 project recovered.
- GNS3 local server configured.
- Docker functioning.
- Cisco router restored.
- DHCP and NAT working.
- PC1 operational.
- Ubuntu Docker Guest operational.
- New Network Automation container operational.
- Python and Ansible available.
- Cisco IOS collection installed.
- Paramiko installed.
- R1 SSH enabled.
- Ansible inventory created.
- Read-only Cisco playbook created and tested.
- Hostname configuration playbook created and executed.
- Cisco R1 hostname changed to R1-ANSIBLE.

TESTED:
- PC1 to router.
- PC1 to internet.
- PC1 DNS.
- Ubuntu Docker Guest to router.
- Ubuntu Docker Guest to internet.
- Ubuntu Docker Guest DNS.
- Ansible controller connectivity.
- Manual SSH login.
- Ansible SSH authentication.
- Ansible Cisco command execution.
- Ansible configuration change.

NOT YET CONFIRMED:
- Idempotency on second execution.
- Updated hostname saved to startup-config.
- Permanent Ansible controller addressing.
- Cleanup of old Docker containers.
- Persistence of Ubuntu Docker Guest runtime network configuration.
- Persistent backup of Ansible files.
- Configuration of additional routers.

NO PRODUCTION DEPLOYMENT:
This is an educational GNS3 lab.

No production Cisco equipment, production network or cloud integration has been configured.

##################################################################################

**ADDENDUM:** THREE-ROUTER GNS3 AND ANSIBLE NETWORK AUTOMATION
**DATE:** 6 December 2026
**PURPOSE:** Continue the existing GNS3 network automation project without repeating completed work.

This addendum continues the previous handover. It records everything completed after the previous stopping point, including the addition of R2 and R3, the multi-router Ansible inventory, interface and DHCP automation, routing, NAT, backups, troubleshooting and current outstanding tasks.

**IMPORTANT:** This addendum supersedes the previous immediate next-action instructions where those tasks have subsequently been completed. The original configure-router.yml idempotency test, however, has not been explicitly confirmed.

======================================================================
1. PROJECT OBJECTIVE
======================================================================

Expand the original single-router Ansible lab into a three-router network automation environment.

The objective is to use ONE Network Automation controller to manage:

- R1: Central/core router and internet gateway.
- R2: First branch router.
- R3: Second branch router.

Ansible should automate:

1. Interface configuration.
2. IP addressing.
3. DHCP configuration.
4. Static routing.
5. NAT configuration.
6. Configuration backups.
7. Saving configurations to startup-config.
8. Verification of network configuration and connectivity.

The user specifically wants to minimise manual Cisco CLI configuration.

Manual configuration should only be used for initial router bootstrap, particularly management addressing and SSH access. The remaining network configuration should be performed through Ansible playbooks.

======================================================================
2. CONFIRMED ARCHITECTURE AND TOPOLOGY
======================================================================

The current topology is a hub-and-spoke design with a shared management/transit LAN.

NAT1 provides internet connectivity to R1.

R1 connects to Switch1, which connects the central management devices and both branch routers.

EXACT CONNECTIONS:

NAT1:
- nat0 -> R1 FastEthernet0/1

R1:
- FastEthernet0/1 -> NAT1
- FastEthernet0/0 -> Switch1 e1

Switch1:
- e0 -> PC1 Ethernet0
- e1 -> R1 FastEthernet0/0
- e2 -> UbuntuDockerGuest-1 eth0
- e3 -> NetworkAutomationTool eth0
- e4 -> R2 FastEthernet0/0
- e5 -> R3 FastEthernet0/0

R2:
- FastEthernet0/0 -> Switch1 e4
- FastEthernet0/1 -> Switch2 e0

R3:
- FastEthernet0/0 -> Switch1 e5
- FastEthernet0/1 -> Switch3 e0

Switch2:
- e0 -> R2 FastEthernet0/1
- A VPCS device named PC2 is planned but has NOT YET been added and tested.

Switch3:
- e0 -> R3 FastEthernet0/1
- A VPCS device named PC3 is planned but has NOT YET been added and tested.

IMPORTANT:
The current branch DHCP and NAT configurations have been configured through Ansible, but end-to-end connectivity from PC2 and PC3 has not yet been tested.

======================================================================
3. CURRENT IP ADDRESSING PLAN
======================================================================

CENTRAL MANAGEMENT NETWORK:

Network: 192.168.121.0/24

| Device | Interface | Address | Allocation |
|--------|-----------|---------|------------|
| R1 | Fa0/0 | 192.168.121.1/24 | Static |
| PC1 | e0 | Previously 192.168.121.2/24 | DHCP previously worked |
| NetworkAutomationTool | eth0 | 192.168.121.11/24 | Static, GNS3 configuration |
| UbuntuDockerGuest | eth0 | 192.168.121.10/24 | Static, manually configured |
| R2 | Fa0/0 | 192.168.121.4/24 | Static bootstrap |
| R3 | Fa0/0 | 192.168.121.5/24 | Static bootstrap |

R1 DHCP exclusions:

192.168.121.1
192.168.121.4 through 192.168.121.5
192.168.121.10
192.168.121.11

Network Automation default gateway:
192.168.121.1

DNS:
8.8.8.8

R1 WAN:
192.168.122.158/24

NAT1 gateway:
192.168.122.1


BRANCH 1 NETWORK:

Network: 192.168.20.0/24

| Device | Address |
|--------|---------|
| R2 Fa0/0 | 192.168.121.4/24 |
| R2 Fa0/1 | 192.168.20.1/24 |
| PC2 | DHCP, not yet tested |

R2 DHCP:
- Pool: R2-LAN
- Network: 192.168.20.0/24
- Gateway: 192.168.20.1
- DNS: 8.8.8.8
- Excluded range: 192.168.20.1 to 192.168.20.20
- Expected first available DHCP address: 192.168.20.21, subject to availability.


BRANCH 2 NETWORK:

Network: 192.168.30.0/24

| Device | Address |
|--------|---------|
| R3 Fa0/0 | 192.168.121.5/24 |
| R3 Fa0/1 | 192.168.30.1/24 |
| PC3 | DHCP, not yet tested |

R3 DHCP:
- Pool: R3-LAN
- Network: 192.168.30.0/24
- Gateway: 192.168.30.1
- DNS: 8.8.8.8
- Excluded range: 192.168.30.1 to 192.168.30.20
- Expected first available DHCP address: 192.168.30.21, subject to availability.


======================================================================
4. NETWORK AUTOMATION CONTROLLER: PERSISTENT NETWORK CONFIGURATION
======================================================================

A problem occurred after restarting the Vagrant VM.

The Network Automation container lost its IPv4 address because the previous IP configuration had been applied manually using udhcpc.

The original temporary commands were:

    ```
	ip addr add 192.168.121.11/24 dev eth0
    ip route replace default via 192.168.121.1
    printf 'nameserver 8.8.8.8\n' > /etc/resolv.conf
	```

These commands were not guaranteed to persist.

The user requested that the controller retain its management address after restarts.

The Docker image entrypoint was inspected:

    ```
	cat /usr/local/bin/entrypoint.sh
	```

The script:
- Creates/activates /root/venv.
- Executes prepare_env.py.
- Starts the container command.

We decided NOT to modify the entrypoint script.

The existing network file was inspected:

    ```
	cat /etc/network/interfaces
	```

It contained sample static and DHCP configuration, but all settings were commented out.

GNS3's Docker appliance Edit Config mechanism was used instead.

The persistent configuration saved through GNS3 was:

    # NetworkAutomationTool static configuration

    ```
	auto eth0
    iface eth0 inet static
        address 192.168.121.11
        netmask 255.255.255.0
        gateway 192.168.121.1
        up echo nameserver 8.8.8.8 > /etc/resolv.conf
	```

The user stopped the node, edited its configuration through GNS3 Edit Config, saved it and restarted the node.

The user confirmed that the following were restored automatically:
- 192.168.121.11/24
- Default gateway 192.168.121.1
- DNS 8.8.8.8

A further container stop/start persistence test was also reported successful.

IMPORTANT:
Persistence across a full subsequent Vagrant VM reboot has NOT been independently reconfirmed after this change. Do not claim that full VM reboot persistence has been tested.

This configuration avoids needing to run udhcpc manually after ordinary container restarts.


======================================================================
5. THREE ROUTERS BOOTSTRAPPED AND ACCESSIBLE THROUGH SSH
======================================================================

R2 and R3 were added to the existing GNS3 project.

Initially, their interfaces were:

    ```
	FastEthernet0/0 unassigned administratively down
    FastEthernet0/1 unassigned administratively down
	```

Both routers use the same Cisco 7200 router template as R1.

The user wanted to automate the rest of their configurations through Ansible, rather than configuring everything manually.

We agreed on a minimal manual bootstrap process.

--------------------------------------------------
5.1 R2 BOOTSTRAP
--------------------------------------------------

R2 was configured manually through its GNS3 console with:

    ```
	enable
    configure terminal

    hostname R2
    ip domain-name gns3.lab

    interface FastEthernet0/0
     description MANAGEMENT_TO_SWITCH1
     ip address 192.168.121.4 255.255.255.0
     no shutdown
     exit

    username ansible privilege 15 secret `ansible`

    ip ssh version 2
    crypto key generate rsa modulus 2048

    line vty 0 4
     login local
     transport input ssh
     exec-timeout 10 0
     exit

    end
	```

The actual password was chosen by the user and must not be included in this handover.

R2 FastEthernet0/1 was left for Ansible configuration.

--------------------------------------------------
5.2 R3 BOOTSTRAP
--------------------------------------------------

R3 was configured similarly:

    ```
	enable
    configure terminal

    hostname R3
    ip domain-name gns3.lab

    interface FastEthernet0/0
     description MANAGEMENT_TO_SWITCH1
     ip address 192.168.121.5 255.255.255.0
     no shutdown
     exit

    username ansible privilege 15 secret `ansible`

    ip ssh version 2
    crypto key generate rsa modulus 2048

    line vty 0 4
     login local
     transport input ssh
     exec-timeout 10 0
     exit

    end
	```

R3 FastEthernet0/1 was left for Ansible configuration.

The user confirmed that both routers passed manual SSH tests from NetworkAutomationTool.

SSH compatibility workaround:

    ```
	ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.4

    ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.5
	```

The legacy ssh-rsa algorithm is required by the older Cisco IOS SSH server.

The Ansible Paramiko backend also needs its key-discovery workaround, as described below.


======================================================================
6. MULTI-ROUTER ANSIBLE INVENTORY
======================================================================

The Ansible working directory remains:

    /root/ansible-lab

The original single-router inventory was replaced with the three-router inventory.

File:

    ```
	/root/ansible-lab/inventory.ini
	```

Current contents:

    ```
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
	```

Explanation:

- core targets R1.
- branches targets R2 and R3.
- routers targets all three routers.
- network_cli establishes Cisco CLI connections over SSH.
- cisco.ios.ios selects the Cisco IOS platform.
- Paramiko provides the SSH transport.

Password prompting is used through --ask-pass.

The router password is not stored in inventory.ini.

--------------------------------------------------
6.1 TEST ALL THREE ROUTERS
--------------------------------------------------

The file `verify-routers.yml` was created.

It retrieves:

    ```
	show running-config | include ^hostname
    show ip interface brief
    show ip route
	```

Execution command:

    ```
	ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
    ansible-playbook -i inventory.ini verify-routers.yml --ask-pass
	```

RESULT:

    ```
	PLAY RECAP

    R1 : ok=2 changed=0 unreachable=0 failed=0
    R2 : ok=2 changed=0 unreachable=0 failed=0
    R3 : ok=2 changed=0 unreachable=0 failed=0
	```

SUCCESS:
Ansible can communicate with all three routers in one execution.

This is a major milestone and should not be repeated unnecessarily.


======================================================================
7. SAVE ALL ROUTER CONFIGURATIONS THROUGH ANSIBLE
======================================================================

The user specifically requested that router configurations must be saved after each configuration playbook to avoid losing changes following restarts.

A standard approach was established using:

    ```
	cisco.ios.ios_config:
      save_when: modified
	```

This saves the running configuration to startup-config when the running and startup configurations differ.

A separate file was created:

    `save-configs.yml`

Contents:

    ```
	---
    - name: Save configurations on all Cisco routers
      hosts: routers
      gather_facts: false

      tasks:
        - name: Save running configuration if different from startup
          cisco.ios.ios_config:
            save_when: modified
	```

Command:

    ```
	ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
    ansible-playbook -i inventory.ini save-configs.yml --ask-pass
	```

RESULT:

    ```
	R1 : ok=1 changed=0 unreachable=0 failed=0
    R2 : ok=1 changed=1 unreachable=0 failed=0
    R3 : ok=1 changed=1 unreachable=0 failed=0
	```

Interpretation:
- R1 already matched startup-config.
- R2 and R3 had unsaved bootstrap changes, which were saved.

The user also previously verified R1's hostname and saved its startup configuration.

**STANDARD RULE:**
Every configuration-changing playbook should include:
1. Pre-change backup.
2. Configuration change.
3. Verification.
4. Save to startup-config using save_when: modified.

Read-only verification playbooks do not require saving.


======================================================================
8. CONFIGURATION BACKUP PLAYBOOK
======================================================================

A backup directory was created:

    ```
	mkdir -p backups
	```

File:

    `backup-routers.yml`

Contents:

    ```
	---
    - name: Backup configurations from all Cisco routers
      hosts: routers
      gather_facts: false

      tasks:
        - name: Backup current running configuration
          cisco.ios.ios_config:
            backup: true
            backup_options:
              dir_path: "{{ playbook_dir }}/backups"
          register: backup_result

        - name: Display backup location
          ansible.builtin.debug:
            msg: "Backup created for {{ inventory_hostname }}: {{ backup_result.backup_path }}"
	```

Execution:

    ```
	ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
    ansible-playbook -i inventory.ini backup-routers.yml --ask-pass
	```

Result:

    ```
	R1 : ok=2 changed=1 unreachable=0 failed=0
    R2 : ok=2 changed=1 unreachable=0 failed=0
    R3 : ok=2 changed=1 unreachable=0 failed=0
	```

All three backup tasks succeeded.

The backup files were verified with:

    ```
	find backups -maxdepth 1 -type f -print

    ls -lh backups
	```

The following files were present at that time:

    ```
	backups/R1_config.2026-12-06@09:41:18
    backups/R2_config.2026-12-06@09:41:17
    backups/R3_config.2026-12-06@09:41:19
	```

File sizes:

    R1 approximately 1.9 KB
    R2 approximately 1.4 KB
    R3 approximately 1.4 KB

IMPORTANT BUSYBOX ISSUE:

The command:

    find backups -maxdepth 1 -type f -ls

failed because BusyBox find does not support -ls.

Use:

    ```
	find backups -maxdepth 1 -type f -print

    ls -lh backups
	```

instead.

IMPORTANT BACKUP LIMITATION:
The backup directory is inside the Network Automation Docker container.

External backup to the Ubuntu VM or Windows host has NOT yet been implemented.

The backups therefore need to be copied to an independent location in a future stage. Do not assume the current backup arrangement protects against container deletion or VM loss.


======================================================================
9. INTERFACE CONFIGURATION THROUGH ANSIBLE
======================================================================

The playbook:

    `configure-interfaces.yml`

was created and successfully executed against R2 and R3 together.

It uses host-specific variables to configure the correct interfaces on each router.

The desired mapping is:

R2:
- Fa0/0: 192.168.121.4/24
- Fa0/0 description: MANAGEMENT_TO_SWITCH1
- Fa0/1: 192.168.20.1/24
- Fa0/1 description: LAN_TO_SWITCH2

R3:
- Fa0/0: 192.168.121.5/24
- Fa0/0 description: MANAGEMENT_TO_SWITCH1
- Fa0/1: 192.168.30.1/24
- Fa0/1 description: LAN_TO_SWITCH3

Playbook contents:

    ```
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
              description: MANAGEMENT_TO_SWITCH1
              ip_address: 192.168.121.5
            - interface: FastEthernet0/1
              description: LAN_TO_SWITCH3
              ip_address: 192.168.30.1

      tasks:
        - name: Backup router configuration before changes
          cisco.ios.ios_config:
            backup: true
            backup_options:
              dir_path: "{{ playbook_dir }}/backups"
          register: prechange_backup

        - name: Display pre-change backup location
          ansible.builtin.debug:
            msg: "{{ inventory_hostname }} backup: {{ prechange_backup.backup_path }}"

        - name: Configure router interfaces
          cisco.ios.ios_config:
            parents: "interface {{ item.interface }}"
            lines:
              - "description {{ item.description }}"
              - "ip address {{ item.ip_address }} 255.255.255.0"
              - "no shutdown"
          loop: "{{ branch_interfaces[inventory_hostname] }}"
          loop_control:
            label: "{{ item.interface }}"

        - name: Save configuration to startup-config
          cisco.ios.ios_config:
            save_when: modified

        - name: Verify interface configuration
          cisco.ios.ios_command:
            commands:
              - show ip interface brief
          register: interface_results

        - name: Display interface verification
          ansible.builtin.debug:
            var: interface_results.stdout_lines
	```

Execution:

    ```
	ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
    ansible-playbook -i inventory.ini configure-interfaces.yml --ask-pass
	```

RESULT:

    ```
	R2 : ok=6 changed=3 unreachable=0 failed=0
    R3 : ok=6 changed=3 unreachable=0 failed=0
	```

SUCCESS.

The playbook completed for both routers.

The full interface verification output was not included in the user's reported result. The playbook itself executed successfully with no failures.

Do not claim that PC2 and PC3 connectivity has been verified yet.


======================================================================
10. DHCP CONFIGURATION THROUGH ANSIBLE
======================================================================

The playbook:

    `configure-dhcp.yml`

was created and successfully executed against R2 and R3.

Its variables define different DHCP pools for each branch router.

R2:

    pool_name: R2-LAN
    network: 192.168.20.0
    gateway: 192.168.20.1
    excluded_start: 192.168.20.1
    excluded_end: 192.168.20.20

R3:

    pool_name: R3-LAN
    network: 192.168.30.0
    gateway: 192.168.30.1
    excluded_start: 192.168.30.1
    excluded_end: 192.168.30.20

DNS:
8.8.8.8

Playbook contents:

    ```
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
            gateway: 192.168.30.1
            excluded_start: 192.168.30.1
            excluded_end: 192.168.30.20

      tasks:
        - name: Backup configuration before DHCP changes
          cisco.ios.ios_config:
            backup: true
            backup_options:
              dir_path: "{{ playbook_dir }}/backups"

        - name: Exclude reserved DHCP addresses
          cisco.ios.ios_config:
            lines:
              - "ip dhcp excluded-address {{ branch_dhcp[inventory_hostname].excluded_start }} {{ branch_dhcp[inventory_hostname].excluded_end }}"

        - name: Configure DHCP pool
          cisco.ios.ios_config:
            parents: "ip dhcp pool {{ branch_dhcp[inventory_hostname].pool_name }}"
            lines:
              - "network {{ branch_dhcp[inventory_hostname].network }} 255.255.255.0"
              - "default-router {{ branch_dhcp[inventory_hostname].gateway }}"
              - "dns-server 8.8.8.8"

        - name: Save configuration to startup-config
          cisco.ios.ios_config:
            save_when: modified

        - name: Verify DHCP configuration
          cisco.ios.ios_command:
            commands:
              - show ip dhcp pool
              - show ip interface brief
          register: dhcp_results

        - name: Display DHCP and interface results
          ansible.builtin.debug:
            var: dhcp_results.stdout_lines
	```

Execution:

    ```
	ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
    ansible-playbook -i inventory.ini configure-dhcp.yml --ask-pass
	```

RESULT:

    ```
	R2 : ok=6 changed=4 unreachable=0 failed=0
    R3 : ok=6 changed=4 unreachable=0 failed=0
	```

SUCCESS.

Both DHCP configuration playbooks completed without errors.

IMPORTANT:
DHCP allocation from R2 and R3 has NOT YET been tested with real branch clients.

The next test must use PC2 and PC3.


======================================================================
11. STATIC ROUTING AUTOMATION
======================================================================

The playbook:

    `configure-routing.yml`

was created and successfully executed against R1, R2 and R3.

STATIC ROUTING DESIGN:

R1:
- 192.168.20.0/24 via 192.168.121.4
- 192.168.30.0/24 via 192.168.121.5
- Existing default route via 192.168.122.1

R2:
- Default route via 192.168.121.1

R3:
- Default route via 192.168.121.1

Playbook contents:

    ```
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
              mask: 0.0.0.0
              next_hop: 192.168.121.1

          R3:
            - destination: 0.0.0.0
              mask: 0.0.0.0
              next_hop: 192.168.121.1

      tasks:
        - name: Backup configuration before routing changes
          cisco.ios.ios_config:
            backup: true
            backup_options:
              dir_path: "{{ playbook_dir }}/backups"

        - name: Configure static routes
          cisco.ios.ios_config:
            lines:
              - "ip route {{ item.destination }} {{ item.mask }} {{ item.next_hop }}"
          loop: "{{ router_routes[inventory_hostname] }}"
          loop_control:
            label: "{{ item.destination }} via {{ item.next_hop }}"

        - name: Save configuration to startup-config
          cisco.ios.ios_config:
            save_when: modified

        - name: Retrieve routing table
          cisco.ios.ios_command:
            commands:
              - show ip route
          register: routing_results

        - name: Display routing verification
          ansible.builtin.debug:
            var: routing_results.stdout_lines
	```

Execution:

    ```
	ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
    ansible-playbook -i inventory.ini configure-routing.yml --ask-pass
	```

RESULT:

    ```
	R1 : ok=5 changed=3 unreachable=0 failed=0
    R2 : ok=5 changed=3 unreachable=0 failed=0
    R3 : ok=5 changed=3 unreachable=0 failed=0
	```

SUCCESS.

The routing playbook completed successfully on all three routers.

The next-hop design was configured through Ansible.

The user provided the play recap, but not the full routing tables for all three routers. Do not claim end-to-end routing has been verified yet.


======================================================================
12. NAT AUTOMATION ON R1
======================================================================

The playbook:

    `configure-nat.yml`

was created to extend R1's existing NAT access list.

R1 already had this entry:

    ```
	access-list 1 permit 192.168.121.0 0.0.0.255
	```

Ansible added:

    ```
	access-list 1 permit 192.168.20.0 0.0.0.255

    access-list 1 permit 192.168.30.0 0.0.0.255
	```

These permit the two branch networks to use the existing NAT/PAT configuration.

Existing NAT overload configuration:

    ```
	ip nat inside source list 1 interface FastEthernet0/1 overload
	```

Existing NAT interfaces:
- Inside: FastEthernet0/0.
- Outside: FastEthernet0/1.

The NAT playbook included:
- Backup before change.
- ACL update.
- Save running-config to startup-config.
- Verification of ACL, NAT statistics and branch routes.

Execution:

    ```
	ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
    ansible-playbook -i inventory.ini configure-nat.yml --ask-pass
	```

RESULT:

    ```
	R1 : ok=5 changed=3 unreachable=0 failed=0
	```

SUCCESS.

R1 ACL verification returned:

    Standard IP access list 1
      10 permit 192.168.121.0, wildcard bits 0.0.0.255
      20 permit 192.168.20.0, wildcard bits 0.0.0.255
      30 permit 192.168.30.0, wildcard bits 0.0.0.255

Routing verification returned:

    Routing entry for 192.168.20.0/24
      Known via "static"
      via 192.168.121.4

    Routing entry for 192.168.30.0/24
      Known via "static"
      via 192.168.121.5

NAT statistics showed:

    Total active translations: 0
    Hits: 0
    Misses: 0

This was before branch client traffic had been generated.

ZERO NAT TRANSLATIONS IS NOT YET A FAILURE.

The branch LANs need actual traffic before NAT translations can be demonstrated.

The user subsequently confirmed that the NAT playbook had been inspected and its syntax verified.

IMPORTANT:
The NAT playbook's current file contents were not reproduced in the latest user message, but its execution succeeded and its resulting ACL and routing outputs were verified.


======================================================================
13. CURRENT ANSIBLE PROJECT FILE STRUCTURE
======================================================================

Working directory:

    ```
	/root/ansible-lab
	```

Files created or confirmed:

    ```
	inventory.ini

    check-router.yml

    configure-router.yml

    reserve-management-ips.yml

    verify-routers.yml

    save-configs.yml

    backup-routers.yml

    configure-interfaces.yml

    configure-dhcp.yml

    configure-routing.yml

    configure-nat.yml

    backups/
	```

The inventory includes R1, R2 and R3.

The controller uses:
- Ansible Core 2.18.6.
- Python 3.11.13.
- cisco.ios 9.2.0.
- ansible.netcommon 7.2.0.
- Paramiko 3.4.0.

Known successful Ansible execution command:

    ```
	ANSIBLE_PARAMIKO_LOOK_FOR_KEYS=False \
    ansible-playbook -i inventory.ini PLAYBOOK_NAME.yml --ask-pass
	```

The environment variable prevents automatic SSH key discovery and makes password authentication work in this lab.

The command generates deprecation warnings in Ansible Core 2.18.6. They are not execution failures.

Do not attempt to upgrade Ansible or change its Python environment unnecessarily.


======================================================================
14. DHCP AND CONNECTIVITY PROBLEMS AFTER VAGRANT RESTART
======================================================================

A significant problem occurred after restarting the Vagrant VM.

NetworkAutomationTool lost its IP address because its previous address had been manually configured using udhcpc.

The first recovery attempt was:

    ```
	udhcpc -i eth0 -q -n -t 5 -T 3
	```

However, it failed to obtain a DHCP lease.

PC1 also lost its DHCP address and could not obtain a new lease.

The following tests were carried out.

R1:

    show ip interface brief
    show ip dhcp pool
    show running-config | section dhcp
    show ip dhcp binding
    show ip dhcp server statistics
    show interfaces FastEthernet0/0
    show running-config | include service dhcp

Relevant DHCP statistics:

    DHCPDISCOVER received: 5
    DHCPOFFER sent: 1
    DHCPREQUEST received: 0
    DHCPACK sent: 0

R1 LAN interface was up/up.

R1 DHCP pool GNS3-LAN still existed.

There was no explicit "no service dhcp" configuration.

The user also assigned PC1 a temporary static address:

    ip 192.168.121.250/24 192.168.121.1

Then:

    ping 192.168.121.1

Result:

    host (192.168.121.1) not reachable

PC1 ARP table:

    arp table is empty

R1 command:

    show ip route 192.168.121.250

Result:
Directly connected via FastEthernet0/0.

R1 command:

    show ip arp 192.168.121.250

Result:
No entry.

This established that the reported PC1 failure was not caused by missing dynamic routing protocols.

The likely area was Layer 2/ARP or the PC1 virtual switching path, but it was not conclusively diagnosed.

The user confirmed that all topology links were correctly wired and powered on.

IMPORTANT LATER DEVELOPMENT:

Rather than continuing with PC1 troubleshooting, the user prioritised restoring NetworkAutomationTool-to-R1 connectivity.

The controller was assigned a static address:

    192.168.121.11/24

With:

    Gateway: 192.168.121.1
    DNS: 8.8.8.8

After this change, NetworkAutomationTool successfully pinged R1 with zero packet loss.

Ansible SSH and playbook execution then succeeded.

Therefore:
- Ansible-to-R1 connectivity is currently working.
- The previous PC1 DHCP/ARP issue remains unresolved.
- Do not repeatedly investigate the PC1 issue unless it blocks the next requested work.

R1's DHCP exclusions now include:

    ip dhcp excluded-address 192.168.121.1
    ip dhcp excluded-address 192.168.121.4 192.168.121.5
    ip dhcp excluded-address 192.168.121.10
    ip dhcp excluded-address 192.168.121.11

The .11 exclusion was applied through Ansible and verified.

The reserve-management-ips.yml playbook was run once with:

    R1 : ok=3 changed=1 failed=0

It was repeated and reported:

    R1 : ok=3 changed=0 failed=0

This confirmed idempotency for the DHCP exclusion playbook.

R1's updated configuration was subsequently saved and verified.


======================================================================
15. CONFIGURATION PERSISTENCE STANDARD
======================================================================

The user explicitly requires all successful router configuration changes to survive router and VM restarts.

Every configuration-changing playbook MUST include:

1. Pre-change backup.
2. Configuration task.
3. Verification.
4. Save to startup-config.

The standard save task is:

    - name: Save configuration to startup-config
      cisco.ios.ios_config:
        save_when: modified

The backup task is:

    - name: Backup configuration before changes
      cisco.ios.ios_config:
        backup: true
        backup_options:
          dir_path: "{{ playbook_dir }}/backups"

Important:
- A backup task can report changed=1 simply because a new backup file was created.
- A save task with save_when: modified saves the router's current configuration if it differs from startup-config.
- Read-only verification playbooks do not require saving.
- Router NVRAM backups are not a replacement for independent external backup storage.

The GNS3 project and Docker container files also need their own persistent storage and backups.

Do not assume that saving the routers' startup-config also protects the Ansible files or backup directory.


======================================================================
16. VERIFIED RESULTS SINCE THE PREVIOUS HANDOVER
======================================================================

1. NetworkAutomationTool static address:
   192.168.121.11/24

   Gateway:
   192.168.121.1

   DNS:
   8.8.8.8

   Persistent GNS3 network configuration was created and container stop/start was tested successfully.

2. R1 DHCP exclusion:
   192.168.121.11 reserved.

3. R1 DHCP exclusion playbook:
   First run changed=1.
   Second run changed=0.

4. R1 startup configuration:
   Updated and verified.

5. R2 and R3 bootstrap:
   SSH successfully tested from NetworkAutomationTool.

6. Multi-router inventory:
   R1, R2 and R3 all accessible.

7. verify-routers.yml:
   R1: ok=2 changed=0 failed=0
   R2: ok=2 changed=0 failed=0
   R3: ok=2 changed=0 failed=0

8. save-configs.yml:
   R1: ok=1 changed=0 failed=0
   R2: ok=1 changed=1 failed=0
   R3: ok=1 changed=1 failed=0

9. backup-routers.yml:
   R1: ok=2 changed=1 failed=0
   R2: ok=2 changed=1 failed=0
   R3: ok=2 changed=1 failed=0

10. Three backup files were verified.

11. configure-interfaces.yml:
    R2: ok=6 changed=3 failed=0
    R3: ok=6 changed=3 failed=0

12. configure-dhcp.yml:
    R2: ok=6 changed=4 failed=0
    R3: ok=6 changed=4 failed=0

13. configure-routing.yml:
    R1: ok=5 changed=3 failed=0
    R2: ok=5 changed=3 failed=0
    R3: ok=5 changed=3 failed=0

14. configure-nat.yml:
    R1: ok=5 changed=3 failed=0

15. NAT ACL verified with all three networks.

16. R1 static branch routes verified:
    192.168.20.0/24 via 192.168.121.4
    192.168.30.0/24 via 192.168.121.5

17. NAT overload remains configured on R1.


======================================================================
17. OPEN ISSUES AND BLOCKERS
======================================================================

P0:
No known immediate blocker to the Ansible configuration work.

P1: TEST PC2 AND PC3 DHCP
The two branch DHCP pools were configured through Ansible, but neither has yet been tested with an actual branch client.

P1: TEST BRANCH END-TO-END ROUTING
Routing playbook succeeded, but actual end-to-end branch connectivity has not been verified.

P1: TEST NAT TRANSLATIONS
R1 showed zero active NAT translations before branch traffic. Generate traffic from PC2 and PC3 and verify translations.

P1: TEST ANSIBLE IDEMPOTENCY FOR THE NEW PLAYBOOKS
The DHCP exclusion playbook was tested twice and reported changed=0 on the second run.

However, idempotency has not yet been separately confirmed for:
- configure-interfaces.yml
- configure-dhcp.yml
- configure-routing.yml
- configure-nat.yml

These should be re-run after the connectivity tests, and unnecessary changes should be investigated.

P2: PC1 DHCP/ARP CONNECTIVITY
After the Vagrant restart, PC1 could not obtain DHCP and a manually configured static address could not ping R1. Its ARP table was empty.

The exact cause was not confirmed.

This issue was temporarily set aside because the user's priority was restoring Ansible-to-R1 connectivity.

P2: EXTERNAL BACKUP STORAGE
Router backup files currently exist inside the Network Automation Docker container only.

An independent copy to the Ubuntu VM or Windows host has not been configured.

P2: TEST FULL VAGRANT REBOOT PERSISTENCE
NetworkAutomationTool static network configuration survived a Docker node stop/start. It has not been independently retested after a complete Vagrant VM reboot.

P2: CLEANUP OLD DOCKER CONTAINERS
Old failed container attempts may still exist. Do not delete any without checking whether GNS3 still references them.

P2: REMOVE ANSIBLE DEPRECATION WARNINGS
Warnings remain about:
- collections_paths
- PARAMIKO_LOOK_FOR_KEYS

They are nonfatal. Defer until core functionality is complete.

P3: TEST HOSTNAME PLAYBOOK IDEMPOTENCY
The original configure-router.yml hostname change succeeded with changed=1. A second explicit run of that exact playbook was not recorded after the previous handover.

R1 hostname was subsequently saved to startup-config, but the original playbook's second-run idempotency test remains unconfirmed.


======================================================================
18. EXACT NEXT ACTION
======================================================================

CURRENT PROJECT STAGE:

The three routers have been configured through Ansible:

- Interfaces configured.
- DHCP configured.
- Static routing configured.
- NAT ACL extended.
- Configurations saved to startup-config.
- Backups created.

The multi-router inventory works.

The Ansible controller has a static management address:

`192.168.121.11/24`

The current routing and NAT playbooks executed successfully.

**NEXT TASK:** TEST THE BRANCH NETWORKS WITH REAL CLIENTS.

**Step 1:** Add a VPCS device named PC2 to GNS3.

Connect:
PC2 Ethernet0 -> Switch2.

**Step 2:** Add a VPCS device named PC3.

Connect:
PC3 Ethernet0 -> Switch3.

**Step 3:** Start both devices.

**Step 4:** On PC2:

    ip dhcp
    show ip

Expected:
- Address in 192.168.20.0/24.
- Gateway 192.168.20.1.
- DNS 8.8.8.8.
- DHCP server 192.168.20.1.

**Step 5:** On PC3:

    ip dhcp
    show ip

Expected:
- Address in 192.168.30.0/24.
- Gateway 192.168.30.1.
- DNS 8.8.8.8.
- DHCP server 192.168.30.1.

**Step 6:** Test PC2:

    ping 192.168.20.1
    ping 192.168.121.1
    ping 192.168.30.1
    ping 8.8.8.8
    ping google.com

**Step 7:** Test PC3:

    ping 192.168.30.1
    ping 192.168.121.1
    ping 192.168.20.1
    ping 8.8.8.8
    ping google.com

**Step 8:** Verify NAT on R1:

    show ip nat translations
    show ip nat statistics

Expected:
NAT translations should appear once branch clients generate traffic through R1.

If an individual test fails, diagnose that point before changing configurations.

Do not assume the whole network is operational merely because playbooks completed successfully.

======================================================================
19. NEXT PROJECT DEVELOPMENT AFTER CONNECTIVITY TESTS
======================================================================

Once PC2 and PC3 pass their tests:

1. Create a combined network verification playbook.
2. Test Ansible idempotency across all configuration playbooks.
3. Create configuration backup automation with timestamps.
4. Copy backups to external persistent storage.
5. Consider making the Ansible inventory and playbooks persistent outside the container.
6. Improve Ansible connection settings and deprecation warnings.
7. Introduce reusable host variables and group variables.
8. Add configuration rollback and recovery procedures.
9. Build further tasks for interfaces, DHCP, routing, NAT and operational verification.

The long-term aim is a reusable three-router Ansible network automation lab that can configure, save, back up and verify multiple Cisco IOS devices using one controller.

======================================================================
20. IMPORTANT OPERATING INSTRUCTIONS FOR THE NEXT CHAT
======================================================================

Continue from this updated state.

Do not repeat:
- GNS3 403 troubleshooting.
- Docker image troubleshooting.
- Initial Ansible installation.
- Initial SSH configuration on R1.
- Three-router inventory creation.
- Interface playbook creation.
- DHCP playbook creation.
- Routing playbook creation.
- NAT playbook creation.

These tasks have been completed and their playbooks executed successfully.

Use simple English and one operational step at a time.

Explain which console each command belongs in:
- R1 console.
- R2 console.
- R3 console.
- PC2 console.
- PC3 console.
- NetworkAutomationTool console.
- Ubuntu VM terminal.

When creating a YAML playbook, use a complete `cat > filename.yml <<'EOF' ... EOF` command so the user does not accidentally paste YAML directly into Bash.

Remember that the Network Automation container uses Alpine Linux and BusyBox. Avoid assuming GNU utilities are available. For example, BusyBox find does not support `-ls`.

Never expose or request the user's router password.

Every configuration-changing Ansible playbook must:
1. Back up the router's running configuration before changes.
2. Apply the configuration.
3. Verify the result.
4. Save changes to startup-config using save_when: modified.

Do not run destructive cleanup commands or remove Docker containers without checking their purpose.

Do not claim branch connectivity or NAT has been proven until PC2 and PC3 successfully test it.

CURRENT STATE:

Three Cisco routers are accessible through one Ansible controller.

R1, R2 and R3 have successfully received interface, DHCP, static routing and NAT-related configuration through Ansible.

Router configurations are saved to startup-config.

Configuration backups have been created inside the Ansible controller.

Ansible multi-router connectivity is working.

EXACT NEXT ACTION:

Add PC2 to Switch2 and PC3 to Switch3, request DHCP leases from R2 and R3, and test branch connectivity and NAT end-to-end.