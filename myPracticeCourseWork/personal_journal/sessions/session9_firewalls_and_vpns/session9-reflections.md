[Personal Learning Record](../../personal_journal/personal_journal.md) | [Session Notes](../sessions/README.md)

# Session 9

## Topics covered

*What topics were covered in this session*

This session focused on setting up an OPNsense firewall and using OpenVPN to access a protected internal network. The main topics I covered were:

- Creating an OPNsense virtual machine using Vagrant and VirtualBox.
- Using NAT, Host-Only and Internal Network adapters.
- Separating a protected Ubuntu network from the Windows host.
- Assigning and configuring an additional OPNsense interface.
- Creating firewall rules to control ICMP and VPN traffic.
- Creating a Certificate Authority, server certificate and client certificate.
- Configuring an OpenVPN remote-access server.
- Exporting an OpenVPN client profile and importing it into OpenVPN Connect on Windows.
- Testing access to the protected Ubuntu Server through the VPN.
- Comparing OpenVPN and WireGuard.

---

## Personal Notes and research following this session

*Which class sessions and personal research refer to technology in this proposal. Link to examples.*

### Original problem with the network design

At first, I used the OPNsense virtual machine with NAT and Host-Only adapters. However, my Windows laptop could already reach the OPNsense LAN interface before I had configured the VPN. This made it difficult to demonstrate what the VPN was actually providing.

I realised that I needed a separate protected network and another virtual machine to represent an internal server that could not be reached directly from Windows.

### Initial topology and identified limitation

The initial design helped me identify that the protected machine needed to be placed on a separate VirtualBox Internal Network. Without this separation, the Windows host already had access to the management network, making it difficult to demonstrate that access to the protected machine was provided specifically by the VPN.

```
+---------------------------------------------------+
|                 Windows 11 laptop                 |
|                  OpenVPN client                   |
+---------------------------------------------------+
                          |
                          v
             [VPN connection: UDP 1194]
       127.0.0.1:1194 via Vagrant port forwarding
                          |
                          v
+---------------------------------------------------+
| OPNsense firewall                                 |
|                                                   |
|   WAN (em0)                           10.0.2.15   |
|   LAN (em1)                       192.168.56.56   |
|   VPN network                       10.8.0.0/24   |
+---------------------------------------------------+
                          |
                          v
             [Existing management network]
                          |
                          v
+---------------------------------------------------+
|             Private LAN test machine              |
|                  192.168.56.100                   |
|      Example IP address assigned to a second VM   |
+---------------------------------------------------+
```

*Changes made to the network design*
To create a genuinely protected network, I changed the Vagrant configuration by adding a third adapter to OPNsense and connecting it to a VirtualBox Internal Network called opnsense-lab.

I also connected an Ubuntu Server virtual machine to the same Internal Network and gave it the static address 192.168.100.100. The OPNsense protected interface was configured as 192.168.100.1/24 and used as the Ubuntu Server’s gateway.

The completed address configuration was:

* OPNsense WAN interface: 10.0.2.15
* OPNsense management interface: 192.168.56.56
* OPNsense protected interface: 192.168.100.1/24
* Ubuntu Server: 192.168.100.100
* Ubuntu Server gateway: 192.168.100.1
* OpenVPN client network: 10.8.0.0/24
* OpenVPN service: UDP port 1194 through 127.0.0.1 port forwarding

I restricted the Vagrant port forwarding for OpenVPN to 127.0.0.1. This allowed my Windows laptop to reach the VPN service through localhost without making the forwarded port listen on every host interface.

*Final network topology*
The final topology separated management access from the protected network. My Windows laptop could manage OPNsense through the Host-Only interface, but it did not have a direct connection to the opnsense-lab Internal Network. Access to the Ubuntu Server therefore had to pass through the OpenVPN tunnel and the OPNsense firewall.

```
+-------------------------------------------------------------------+
|                         Windows 11 laptop                         |
|                    Management + OpenVPN client                    |
+-------------------------------------------------------------------+
                 |                                 |
                 v                                 v
  +-----------------------------+   +-----------------------------+
  |        Management path      |   |         VPN access          |
  |          Host-Only          |   |             NAT             |
  |       192.168.56.0/24       |   |          UDP 1194           |
  |             |               |   |     via 127.0.0.1:1194      |
  |             v               |   |             |               |
  |             em1             |   |             v               |
  |      192.168.56.56          |   |             em0             |
  +-----------------------------+   |         10.0.2.15           |
                 |                  +-----------------------------+
                 +----------------+----------------+
                                  |
                                  v
+-------------------------------------------------------------------+
|                         OPNsense firewall                         |
|                                                                   |
|       em0 WAN       |       em1 LAN       |      em2 OPT1         |
|       10.0.2.15     |    192.168.56.56    |   192.168.100.1       |
|                                                                   |
|                   OpenVPN network: 10.8.0.0/24                    |
+-------------------------------------------------------------------+
                                  |
                                  v
+-------------------------------------------------------------------+
|                        Protected network                          |
|                 Internal Network: opnsense-lab                    |
|                        192.168.100.0/24                           |
+-------------------------------------------------------------------+
                                  |
                                  v
+-------------------------------------------------------------------+
|                           Ubuntu Server                           |
|                          192.168.100.100                          |
|                      Gateway: 192.168.100.1                       |
+-------------------------------------------------------------------+
```

*OpenVPN and WireGuard comparison*

I also compared OpenVPN and WireGuard.

WireGuard is lighter and uses fixed modern cryptographic choices. It is suitable for straightforward VPN configurations and networks where UDP traffic is permitted.

OpenVPN provides more flexibility around certificates, TCP or UDP transport, proxies and enterprise authentication. I used OpenVPN in this exercise because the OPNsense configuration was based on certificates, a local VPN user and an exported client profile.

The main differences I identified were:

* Speed and overhead: WireGuard has a smaller codebase and uses cryptographic components such as ChaCha20-Poly1305 and Curve25519. OpenVPN has a larger codebase and more protocol overhead.
* Network traversal: WireGuard uses UDP, while OpenVPN can use TCP or UDP and can operate through proxies.
* Security and configuration: WireGuard uses fixed cryptographic choices and static key pairs. OpenVPN supports certificates, configurable cryptographic settings and additional authentication methods.
* Compatibility: OpenVPN supports a wide range of operating systems and older network devices. WireGuard has broad support across modern operating systems, but older firmware may not include it.

For this practical exercise, OpenVPN was the appropriate choice because it matched the certificate-based OPNsense configuration being implemented.


*Supporting files*
The detailed evidence for this session is recorded in the following locations:

* Full OPNsense configuration procedure
* Commands and terminal output
* Configuration and testing screenshots

---

## Exercises and results
*What exercises did you complete. What results. Screen shots and notes*

*1. Provisioning OPNsense with Vagrant*
I ran vagrant up to create the OPNsense virtual machine. Vagrant imported the punktde/freebsd-141-ufs box and configured three network adapters:

* Adapter 1: NAT
* Adapter 2: Host-Only
* Adapter 3: Internal Network

The Vagrant configuration also forwarded:

* OPNsense UDP port 1194 to Windows UDP port 1194 for OpenVPN.
* OPNsense port 22 to Windows port 2222 for SSH.

The provisioning process converted the FreeBSD installation into OPNsense 24.7 and installed the required OPNsense packages. The first provisioning run shut the virtual machine down after completion, so I ran vagrant up again to start the completed OPNsense system.


*2. Modifying the Vagrant network configuration*
I added the third network adapter to the Vagrantfile:

```
# Protected internal network for Ubuntu Server
config.vm.network "private_network", ip: "192.168.100.1", virtualbox__intnet: "opnsense-lab"
```
I also restricted the OpenVPN forwarded port to localhost:

```
config.vm.network "forwarded_port", guest: 1194, host: 1194, protocol: "udp", host_ip: "127.0.0.1"
```
After making these changes, I destroyed the previous OPNsense virtual machine and recreated it so that I could start with the revised network configuration.


*3. Creating the protected internal network*
I connected an Ubuntu Server virtual machine to the opnsense-lab Internal Network and configured its static network settings using a YAML file.

The Ubuntu Server was configured with:

* Address: 192.168.100.100
* Gateway: 192.168.100.1

I then assigned and enabled the third OPNsense interface. The completed OPNsense interface configuration was:

* WAN (em0): 10.0.2.15/24
* LAN (em1): 192.168.56.56/24
* OPT1 (em2), renamed opnsense-lab: 192.168.100.1/24

The opnsense-lab interface used:

* Static IPv4 addressing
* No IPv6 configuration


*4. Testing the isolated network*
I created an ICMP firewall rule on the opnsense-lab interface to allow the Ubuntu Server to ping the OPNsense gateway.

The ping from Ubuntu to 192.168.100.1 succeeded. This confirmed that:

* Ubuntu was connected to the correct Internal Network.
* The Ubuntu static IP configuration was working.
* Ubuntu could reach the OPNsense protected interface.
* The OPNsense interface firewall rule was allowing the test traffic.

I then tried to ping 192.168.100.100 directly from Windows before connecting to the VPN. The ping failed because Windows had no direct connection or route to the opnsense-lab Internal Network.

The failed ping did not prove firewall enforcement by itself, but it confirmed that the Ubuntu Server was not directly available through the Windows management network.


*5. Creating the certificates and VPN user*
I created the following items in OPNsense:

* An internal Certificate Authority named OPNsense-LAB-CA
* A server certificate named OPNsense-VPN-SERVER
* A local VPN user named vpntestuser
* A client certificate named vpntestuser-cert
* A TLS static key named OPNsense-LAB-TLS-KEY

The Certificate Authority was used to sign the server and client certificates. The server certificate identified the OpenVPN server, while the client certificate was associated with the VPN client.

*6. Configuring the OpenVPN server*
I created an OpenVPN server instance with the following main settings:

* Protocol: UDP IPv4
* Port: 1194
* VPN network: 10.8.0.0/24
* Protected local network: 192.168.100.0/24
* Authentication: Local Database
* Strict user and certificate matching: Enabled
* Redirect Gateway: Disabled

I left Redirect Gateway disabled because I only wanted traffic for the protected Ubuntu network to pass through the VPN. I did not want to route all Windows internet traffic through OPNsense.

The OPNsense WAN address was 10.0.2.15/24, which was supplied by the VirtualBox NAT network. I checked the WAN settings because the interface was using a private address.

*7. Configuring the firewall rules*
I added a WAN firewall rule allowing UDP traffic to port 1194. This allowed the Windows OpenVPN client to reach the OpenVPN service through the Vagrant port forwarding.

I then created an OpenVPN firewall rule that allowed:

Source: VPN network 10.8.0.0/24
Protocol: ICMP
Destination: Ubuntu Server 192.168.100.100

I limited the initial VPN firewall rule to ICMP because ping was sufficient to prove connectivity without granting access to additional services.

*8. Exporting the VPN client profile*
I configured the OpenVPN client export using:

* Hostname: 127.0.0.1
* Port: 1194
* User certificate: vpntestuser-cert

I downloaded the generated .ovpn user profile and imported it into OpenVPN Connect on my Windows laptop.

*9. Testing the VPN connection*
I connected using the VPN account, and OpenVPN Connect reported that the VPN was securely connected.

After the VPN connection was established, I tested connectivity from Windows to the Ubuntu Server at 192.168.100.100. The test succeeded, showing that Windows could access the protected Ubuntu network through the OpenVPN tunnel and OPNsense firewall.

The traffic path was:

```
Windows OpenVPN client
        |
        | UDP 1194 through 127.0.0.1
        v
OPNsense OpenVPN server
        |
        | VPN client network: 10.8.0.0/24
        v
OPNsense OpenVPN firewall rule
        |
        | ICMP permitted to 192.168.100.100
        v
Ubuntu Server
192.168.100.100
```
I also recorded tracert -d 192.168.100.100 as a routing test in the configuration notes, with the expected traffic path passing through the VPN gateway before reaching the Ubuntu Server.

The complete configuration stages and screenshots are available in:

* OPNsense-configurations-steps.md
* commands-used.md
* screenshots/after-vagrantfile-changes/

---

## Summary of learning
*What did you learn through these exercises*
This session helped me understand why the network topology is just as important as the VPN configuration. My first design did not clearly demonstrate protected access because the Windows host could already reach the OPNsense management interface.

Adding a separate VirtualBox Internal Network and an Ubuntu Server gave me a protected system that could not be reached directly from Windows. This allowed me to test the difference between management access and access provided through the VPN.

I learned how OPNsense separates its WAN, management and protected interfaces, and how firewall rules decide which traffic is allowed between the networks. I also learned how a Certificate Authority, server certificate, client certificate, VPN user and TLS static key work together in an OpenVPN configuration.

The final result was a working remote-access VPN between my Windows laptop and OPNsense. Before connecting, Windows could not reach the protected Ubuntu Server. After connecting, Windows could send ICMP traffic to the Ubuntu Server through the VPN and the OPNsense firewall.

This exercise gave me practical experience in:

* VirtualBox network isolation.
* OPNsense interface configuration.
* OpenVPN remote-access configuration.
* Certificate-based VPN authentication.
* Routing between VPN and protected networks.
* Firewall rules based on least-privilege access.
* Testing connectivity before and after establishing a VPN tunnel.
