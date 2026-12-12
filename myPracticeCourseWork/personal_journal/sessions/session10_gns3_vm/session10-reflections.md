[Personal Learning Record](../../personal_journal/personal_journal.md) | [Session Notes](../sessions/README.md) 

# Session 10

## Topics covered
*What topics were covered in this session*
This session focused on network automation using Ansible and GNS3, using a virtual Cisco router to learn how network devices can be configured and managed automatically rather than configuring every device manually.

The main topics covered were:

- **GNS3 network simulation:** Building and managing a virtual network using Cisco routers, Ethernet switches and Docker-based Linux machines.
- **Docker containers:** Using Ubuntu and Network Automation Docker appliances as virtual machines within GNS3.
- **Network configuration:** Configuring IPv4 addresses, subnet masks, default gateways, DHCP, DNS and NAT/PAT.
- **Network connectivity:** Testing communication between devices using ping and checking connectivity to the internet.
- **SSH configuration:** Enabling SSH on a Cisco router, generating RSA keys and configuring local user authentication.
- **Ansible installation and configuration:** Understanding the Ansible controller, Python dependencies, Cisco IOS collections and inventory files.
- **Ansible playbooks:** Creating YAML playbooks to retrieve information from Cisco routers and apply configuration changes automatically.
- **Network automation and idempotency:** Understanding how Ansible can apply configurations consistently and avoid unnecessary changes.
- **The main objective was to establish communication between an Ansible controller and a Cisco router and successfully automate a router configuration change.**

---

## Personal Notes and research following this session
*Which class sessions and personal research refers to technology in this proposal. Link to examples.*
I researched how Ansible communicates with Cisco IOS devices through SSH and how GNS3 uses Docker containers to provide lightweight virtual machines within network topologies.

I learned that Ansible uses different components to automate network devices:

- **Inventory:** Identifies the devices Ansible needs to manage and their IP addresses.
- **Connection plugin:** Establishes the connection to the network device using SSH.
- **Collections:** Provide modules designed for particular network vendors, such as Cisco IOS.
- **Playbooks:** YAML files containing the tasks Ansible should execute.
- **Modules:** Perform specific operations, such as retrieving router information or changing interface configurations.

I also researched the following technologies and documentation:

GNS3 Docker integration: Explains how Docker containers can be added to GNS3 topologies and connected to virtual switches and routers.
https://docs.gns3.com/docs/emulators/docker-support-in-gns3

Ansible network automation: Explains how Ansible manages network devices through network connections and automation modules.
https://docs.ansible.com/projects/ansible/latest/network/getting_started/first_playbook.html

Cisco IOS integration with Ansible: Explains how to configure Ansible to communicate with Cisco routers using the network_cli connection.
https://docs.ansible.com/ansible/latest/network/user_guide/platform_ios.html

Cisco IOS command module: Explains how Ansible retrieves information and executes commands on Cisco IOS devices.
https://docs.ansible.com/ansible/latest/collections/cisco/ios/ios_command_module.html

Cisco IOS configuration module: Explains how to apply configuration changes to Cisco routers through Ansible.
https://docs.ansible.com/ansible/latest/collections/cisco/ios/ios_config_module.html

Docker volumes: I investigated how Docker manages persistent volumes and how volume copying can affect container creation.
https://docs.docker.com/engine/storage/volumes/

I also researched the differences between manual network configuration and automated configuration management. Ansible can apply the same configuration to multiple devices, reducing repetitive manual work and helping maintain consistency across a network.

Connection to earlier networking topics: This practical work builds on IP addressing, subnetting, DHCP, routing, NAT, network connectivity and SSH. These concepts are required before introducing network automation because Ansible must have reliable network connectivity and authentication to manage a router.

---

## Exercises and results
*What exercises did you complete. What results. Screen shots and notes*

### 1- Build the GNS3 network topology
I created a virtual network using GNS3 with:

- Cisco R1 router.
- Ethernet Switch1.
- PC1 (VPCS).
- Ubuntu Docker Guest.
- Network Automation Docker container.
- NAT1 for internet connectivity.

The devices were connected through the virtual switch, with the Cisco router providing the LAN gateway and internet routing.

**Result:** Successfully created the topology and established communication between the network devices.

---

### 2- Configure Cisco router addressing and DHCP
I configured the Cisco router with the following addressing:

```
+------------------------------------------------+
| Device					|	IP address		 |
|------------------------------------------------|
| R1 LAN					|	192.168.121.1/24 |
|------------------------------------------------|
| PC1						|	192.168.121.2/24 |
|------------------------------------------------|
| Network Automation		|	192.168.121.3/24 |
|------------------------------------------------|
| Ubuntu Docker Guest		|	192.168.121.10/24|
|------------------------------------------------|
| R1 WAN					|	192.168.122.158	 |
+------------------------------------------------+
```

I configured DHCP on R1 to allocate addresses to LAN devices and configured the router's default route and NAT/PAT to provide internet access.

**Result:** PC1 successfully obtained an IP address through DHCP. The Ubuntu guest was configured with a static address, and the Network Automation container obtained its address through DHCP.

---

### 3- Test network connectivity
I used ping to test communication between the devices and verify internet connectivity.

Commands included:

```
ping 192.168.121.1
ping 8.8.8.8
ping google.com
```

I performed these tests from PC1 and the Ubuntu Docker Guest.

**Result:** All three tests succeeded. The devices could communicate with the router, access the internet and resolve DNS names.

---

### 4- Configure SSH on Cisco R1
I enabled SSH version 2 on the Cisco router, configured a local user account and generated a 2048-bit RSA key pair.

The SSH configuration allowed remote authentication using the local router account.

I then connected from the Network Automation container to R1 using SSH.

**Result:** Successfully established an SSH connection and accessed the Cisco router remotely.

During this exercise, I encountered an SSH compatibility issue because the older Cisco IOS router offered the legacy ssh-rsa host-key algorithm. I resolved this for the lab connection by enabling that algorithm specifically in the SSH client command.

---

### 5- Prepare the Ansible automation environment

I configured the Network Automation Docker appliance and checked the installed software.

The final environment included:
```
+-----------------------------------+
| Component				|	Version |
|-----------------------------------|
| Alpine Linux			|	3.19.7  |
|-----------------------------------|
| Python				|	3.11.13 |
|-----------------------------------|
| Ansible Core			|	2.18.6  |
|-----------------------------------|
| Cisco IOS collection	|	9.2.0   |
|-----------------------------------|
| Ansible Netcommon		|	7.2.0   |
|-----------------------------------|
| Paramiko				|	3.4.0   |
+-----------------------------------+
```
I created an Ansible project directory and an inventory file containing the Cisco router's management IP address and connection settings.

I also configured Ansible to use the Paramiko SSH backend.

**Result:** Ansible was successfully installed and configured to communicate with the Cisco router.

---

### 6- Retrieve Cisco router information using Ansible

I created a playbook called `check-router.yml` using the `cisco.ios.ios_command module`.

The playbook executed:

```
show version
show ip interface brief
```

It retrieved the router's operating system version, hardware information and interface addresses.

**Result:** The playbook executed successfully.

The output confirmed that Ansible could authenticate to the router and retrieve its configuration information remotely.

The execution result was:

```
PLAY RECAP
R1 : ok=2 changed=0 unreachable=0 failed=0
```

No router configuration was changed during this exercise.

---

### 7- Change the Cisco router hostname using Ansible

I created another playbook called configure-router.yml.
I used the cisco.ios.ios_config module to change the router hostname from R1 to R1-ANSIBLE.
The playbook then used cisco.ios.ios_command to verify the change.

The configuration command was:

```
- name: Change router hostname
  cisco.ios.ios_config:
    lines:
      - hostname R1-ANSIBLE
```

**Result:** Successfully changed the Cisco router hostname through Ansible without manually entering the configuration commands into the router console.

The verification returned:

```
hostname R1-ANSIBLE
```

The playbook finished with:

```
PLAY RECAP
R1 : ok=3 changed=1 unreachable=0 failed=0
```

This was the main practical achievement of the session because it demonstrated that Ansible could make actual configuration changes to a Cisco router remotely.

Screenshots and practical evidence to include
The following screenshots or terminal captures would provide evidence of the exercises:
GNS3 topology showing R1, Switch1, PC1, Ubuntu Docker Guest, Network Automation and NAT1.
Cisco router output showing show ip interface brief.
PC1 output showing its DHCP address and successful ping tests.
Ubuntu Docker Guest output showing its IP address and successful connectivity tests.
Network Automation terminal showing the Ansible version.
Successful SSH connection from Network Automation to R1.
Successful execution of check-router.yml.
Successful execution of configure-router.yml showing the hostname changed to R1-ANSIBLE.
The most important evidence is the successful Ansible playbook execution and the verification of the new router hostname.

---

## Summary of learning
*What did you learn through these exercises*
Through these exercises, I learned how network automation works in practice and how Ansible can manage Cisco network devices remotely.

Before this session, I was mainly configuring network devices manually through their command-line interfaces. I now understand how automation tools can perform the same tasks using structured instructions and playbooks.
I learned how to build a virtual network in GNS3, configure IP addressing, DHCP, NAT and internet connectivity, and establish SSH access between an automation controller and a Cisco router.
I also gained practical experience using Docker containers as lightweight network devices and Linux environments within GNS3.
The most important lesson was understanding how Ansible works with Cisco IOS. I created an inventory, configured the SSH connection, used Cisco-specific Ansible modules and successfully executed a playbook to retrieve router information and change its hostname.
I also learned about troubleshooting compatibility problems between Docker, GNS3, Python, Ansible and Cisco SSH. This helped me understand that successful automation depends not only on writing playbooks but also on ensuring that the network, authentication and software dependencies are correctly configured.
Overall, this session gave me practical experience of how network administrators can automate repetitive configuration tasks, reduce manual errors, improve consistency and manage multiple network devices more efficiently.

**Further work:** I plan to test Ansible idempotency by running the hostname playbook again, then extend the exercises to automate interface configuration, DHCP settings, routing and configuration backups.
**Update regarding the further work:** Ansible automation is tested on CISCO Router configuration and implementing DHCP configuration also.