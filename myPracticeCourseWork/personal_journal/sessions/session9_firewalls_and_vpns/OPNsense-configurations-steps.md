## Step by step OPNsense configurations:

### Stage 1: Assign the third interface:
- Navigate to: Interfaces → OPT1
- Configure the following:
	- Enable Interface: Checked
	- Description: opnsense-lab
	- IPv4 Configuration Type: Static IPv4
	- IPv4 Address: 192.168.100.1/24
	- IPv6 Configuration Type: None
	- Block private networks: Unchecked
	- Block bogon networks: Unchecked
	- Do not configure an upstream gateway on this interface
- Click Save, then Apply Changes

- Configure the OPT1 firewall rule: This is important because OPNsense blocks traffic on a newly created optional interface by default.
	- Navigate to: Firewall → Rules → opnsense-lab
	- Click Add and configure:
		- Action: Pass
		- Interface: opnsense-lab
		- Direction: In
		- TCP/IP Version: IPv4
		- Protocol: ICMP
		- ICMP type: Echo request
		- Source: opnsense-lab net
		- Destination: This Firewall
		- Description: Allow Ubuntu to ping OPNsense gateway
		- Leave the other settings at their defaults
	- Click Save, then Apply Changes
	This rule allows Ubuntu to ping its gateway. It does not allow your Windows laptop to access Ubuntu.
	
- Test connectivity from Ubuntu to OPNsense:
	- Open your Ubuntu terminal and run `ping -c 4 192.168.100.1`, Expected: Success. This proves:
		- Ubuntu is connected to the correct Internal Network
		- Its IP addressing is configured correctly
		- OPNsense OPT1 is reachable
		- The firewall permits the ICMP traffic
		If it fails, do not continue, troubleshoot first.

- Test that Windows cannot access Ubuntu directly:
	- Return to Windows PowerShell and run `ping 192.168.100.100`, Expected: Failure.
	- The Windows laptop should not have a direct route to the protected Internal Network
	- Important: The failed ping alone does not prove that the firewall is blocking access. It is expected because Windows has no direct connection to the Internal Network. We will demonstrate firewall enforcement and VPN routing separately.

---

## Stage 2: Create the OpenVPN certificates and VPN user
- Create a Certificate Authority (CA): A Certificate Authority is responsible for issuing and signing certificates used to establish trust between the VPN server and client. Configure:
	- Navigate to: System → Trust → Authorities
	- Click Add and configure:
		- Method: Create an internal Certificate Authority
		- Description: OPNsense-LAB-CA
		- Key Type: RSA-4096
		- Digest Algorithm: SHA512
		- Lifetime: 3650
		- Country: Britain (UK)
		- Common Name: OPNsense-LAB-CA
	- Leave optional fields blank and click Save

- Create the OpenVPN server certificate:
	- Navigate to: System → Trust → Certificates
	- Click Add and configure:
		- Method: Create an internal Certificate
		- Description: OPNsense-VPN-SERVER
		- Type: Server certificate
		- Private key location: Save on this firewall
		- Key type: RSA-4096
		- Digest Algorithm: SHA512
		- Issuer: OPNsense-LAB-CA
		- Lifetime: 825
		- Country CodeL Britain (UK)
		- Common Name: OPNsense-VPN-SERVER
	- Leave optional fields blank and click Save
* Why do we need this?
The server certificate allows the Windows OpenVPN client to verify that it is communicating with the intended VPN server.

The CA was created earlier signs this certificate.

- Create the VPN user:
	- Navigate to: System → Access → Users
	- Click Add and configure:
		- Username: vpntestuser
		- Password: opnsense (Here you need to choose strong password, I chose `opnsense` just for demo purposes)
		- Do not grant administrative privileges to this user
	- Click Save

- Create the VPN client certificate:
	- Navigate to: System → Access → Users
	- Find `vpntestuser` and click Edit
	- Scroll down and click on add/create certificate
	- Configure:
		- Method: Create an internal Certificate
		- Description: vpntestuser-cert
		- Type: Client Certificate
		- Key Type: RSA-4096
		- Digest Algorithm: SHA512
		- Issuer: OPNsense-LAB-CA
		- Common Name: vpntestuser-cert
		- Lifetime: 825
	- Click Save

The important distinction is:
	- Server certificate: identifies the VPN server
	- Client certificate: identifies your VPN client
	- CA: establishes trust in both certificates
OPNsense documents this certificate arrangement in its Road Warrior configuration guide.

---

## Stage 3: Configure the OpenVPN server in OPNsense
Now configuring OPNsense to accept VPN connections from the Windows 11 laptop (the host)

The goal is to establish a VPN tunnel between Windows and OPNsense, then allow traffic through that tunnel to Ubuntu

The configuration follows the OPNsense Road Warrior documentation

- Create the OpenVPN static key: An additional security component is required for the configuration we are following: a TLS static key. To configure:
	- Navigate to: VPN → OpenVPN → Instances → Static Keys
	- Click Add and configure:
		- Description: OPNsense-LAB-TLS-KEY
		- Mode: auth
		- Click the generate key button (gear icon) to generate the key
	- Click Save

* This key provides an additional authentication layer for the TLS control channel. It is separate from your CA and certificates.

- Create OpenVPN Instances:
	- Navigate to: VPN → OpenVPN → Instances
	- Click Add and configure:
		- Role: Server
		- Description: OPNsense-Remote-Access
		- Enabled: Checked
		- Protocol: UDP IPv4
		- Port: 1194
		- Bind address: Leave empty
		- Server IPv4: 10.8.0.0/24
		- Certificate: OPNsense-VPN-SERVER
		- TLS static key: OPNsense-LAB-TLS-KEY
		- Authentication: Local Database
		- Strict User/CN Matching: Yes
		- Local Network: 192.168.100.0/24
		- Redirect Gateway: Disabled
	- Leave other settings at their defaults unless OPNsense requires a value and click Save and Apply

* Important: Do not enable Redirect Gateway. We only want traffic destined for the protected Ubuntu network to use the VPN, not all your laptop's Internet traffic.
* The 10.8.0.0/24 network is dedicated to VPN clients.
* The 192.168.100.0/24 network tells the VPN client which private network is accessible through the tunnel.

---

## Stage 4: Configure the firewall rules

- Create the WAN firewall rule: We need to allow the Windows laptop to reach the OpenVPN server. Configure as:
	- Navigate to: Firewall → Rules → WAN
	- Click Add and configure:
		- Action: Pass
		- Interface: WAN
		- Direction: In
		- TCP/IP Version: IPv4
		- Protocol: UDP
		- Source: Any
		- Destination: WAN address
		- Destination port: 1194
		- Description: Allow-OpenVPN-UDP-1194
	- Click Save and Apply

* The Vagrant port forwarding already restricts the host-side listener to 127.0.0.1, so this rule does not by itself expose the VPN to the wider physical network.

- Create the VPN-to-Ubuntu firewall rule: Now we control what authenticated VPN clients can access. Configure as:
	- Navigate to: Firewall → Rules → OpenVPN
	- Click Add and configure:
		- Action: Pass
		- Interface: OpenVPN
		- Direction: In
		- TCP/IP Version: IPv4
		- Protocol: ICMP
		- Source: Single host or Network `10.8.0.0/24`
		- Destination: Single host or Network `192.168.100.100`
		- Description: VPN-to-Ubuntu-ICMP
	- Click Save and Apply

* Why ICMP only? Initially, we only need ping to prove connectivity. We will avoid granting unrestricted network access when it is not necessary.

---

## Stage 5: Export the VPN client profile and Import it into OpenVPN app:
Here we are exporting the VPN client profile file and then import it int the OpenVPM app on the windows machine to allow it to join the private/isolated network we previously create that ubuntu is within that network.

- Configure the export settings and download the file:
	- Navigate to: VPN → OpenVPN → Client Export
	- Configure:
		- Remote Access Server: OPNsense-Remote-Access udp4:1194
		- Export Type: File Only
		- Hostname: 127.0.0.1
		- Port: 1194
		- Leave everything else as default
	- Scroll down to Accounts / Certificates
	- Find `vpntestuser-cert` and click on the download icon that on the same row to download the `.ovpn` file
	- Save the certificate file somewhere safe
	
* Important: Use 127.0.0.1, not 192.168.56.56 or 10.0.2.15. The Vagrant port forwarding is intended to expose the VPN service to the Windows host through localhost.

- Import the certificate file into the OpenVPM app on the windows machine:
	- Download `OpenVPN Conect` app on the windos machine
	- Click on `Upload File` at the bottom
	- Click on Import on the new window to confirm
	- Click on Connect button and type the username `vpntestuser` and the password `opnsense` then Enter
	- And Bingo!! 'You are Securely Connected!'
	
- Test connectivity:
	- On the windows machine, open PowerShell/Terminal window
	- Type this command `ping 192.168.100.100` to ping ubuntu VM
	- Expected: Success
	- Type `tracert -d 192.168.100.100` to show the routing to ubuntu VM
	- Expected: `10.8.0.1` and `192.168.100.100`