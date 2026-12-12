Trying 127.0.0.1...
Connected to 127.0.0.1.
Escape character is '^]'.
Connected to Dynamips VM "R1" (ID 1, type c7200) - Console port
Press ENTER to get the prompt.
on Interface FastEthernet0/0, changed state to up
R1(config)#end
*Dec  4 20:00:26.911: %LINEPROTO-5-UPDOWN: Line protocol on Interface FastEthernet0/1, changed state to up
R1(config)#end
R1#
*Dec  4 20:00:34.999: %SYS-5-CONFIG_I: Configured from console by console
R1#
*Dec  4 20:00:40.735: %DHCP-6-ADDRESS_ASSIGN: Interface FastEthernet0/1 assigned DHCP address 192.168.122.158, mask 255.255.255.0, hostname R1

R1#show ip interface brief
Any interface listed with OK? value "NO" does not have a valid configuration

Interface                  IP-Address      OK? Method Status                Protocol
FastEthernet0/0            192.168.121.1   YES manual up                    up      
FastEthernet0/1            192.168.122.158 YES DHCP   up                    up      
NVI0                       unassigned      NO  unset  up                    up      
R1#show ip dhcp pool

Pool GNS3-LAN :
 Utilization mark (high/low)    : 100 / 0
 Subnet size (first/next)       : 0 / 0 
 Total addresses                : 254
 Leased addresses               : 0
 Pending event                  : none
 1 subnet is currently in the pool :
 Current index        IP address range                    Leased addresses
 192.168.121.1        192.168.121.1    - 192.168.121.254   0
R1#show ip route
Codes: L - local, C - connected, S - static, R - RIP, M - mobile, B - BGP
       D - EIGRP, EX - EIGRP external, O - OSPF, IA - OSPF inter area 
       N1 - OSPF NSSA external type 1, N2 - OSPF NSSA external type 2
       E1 - OSPF external type 1, E2 - OSPF external type 2
       i - IS-IS, su - IS-IS summary, L1 - IS-IS level-1, L2 - IS-IS level-2
       ia - IS-IS inter area, * - candidate default, U - per-user static route
       o - ODR, P - periodic downloaded static route, H - NHRP, l - LISP
       a - application route
       + - replicated route, % - next hop override

Gateway of last resort is 192.168.122.1 to network 0.0.0.0

S*    0.0.0.0/0 [1/0] via 192.168.122.1
      192.168.121.0/24 is variably subnetted, 2 subnets, 2 masks
C        192.168.121.0/24 is directly connected, FastEthernet0/0
L        192.168.121.1/32 is directly connected, FastEthernet0/0
      192.168.122.0/24 is variably subnetted, 2 subnets, 2 masks
C        192.168.122.0/24 is directly connected, FastEthernet0/1
L        192.168.122.158/32 is directly connected, FastEthernet0/1
R1#show ip nat statistics
Total active translations: 0 (0 static, 0 dynamic; 0 extended)
Peak translations: 0
Outside interfaces:
  FastEthernet0/1
Inside interfaces: 
  FastEthernet0/0
Hits: 0  Misses: 0
CEF Translated packets: 0, CEF Punted packets: 0
Expired translations: 0
Dynamic mappings:
-- Inside Source
[Id: 1] access-list 1 interface FastEthernet0/1 refcount 0

Total doors: 0
Appl doors: 0
Normal doors: 0
Queued Packets: 0
R1#ping 192.168.122.1
Type escape sequence to abort.
Sending 5, 100-byte ICMP Echos to 192.168.122.1, timeout is 2 seconds:
!!!!!
Success rate is 100 percent (5/5), round-trip min/avg/max = 12/39/60 ms
R1#ping 8.8.8.8
Type escape sequence to abort.
Sending 5, 100-byte ICMP Echos to 8.8.8.8, timeout is 2 seconds:
!!!!!
Success rate is 100 percent (5/5), round-trip min/avg/max = 28/44/68 ms
R1#show ip
% Incomplete command.

R1#ping 192.168.121.1
Type escape sequence to abort.
Sending 5, 100-byte ICMP Echos to 192.168.121.1, timeout is 2 seconds:
!!!!!
Success rate is 100 percent (5/5), round-trip min/avg/max = 4/8/12 ms
R1#ping 8.8.8.8
Type escape sequence to abort.
Sending 5, 100-byte ICMP Echos to 8.8.8.8, timeout is 2 seconds:
!!!!!
Success rate is 100 percent (5/5), round-trip min/avg/max = 32/56/80 ms
R1#ping google.com
Translating "google.com"
% Unrecognized host or address, or protocol not running.

R1#copy running-config startup-config
Destination filename [startup-config]? 
Warning: Attempting to overwrite an NVRAM configuration previously written
by a different version of the system image.
Overwrite the previous NVRAM configuration?[confirm]
Building configuration...
[OK]
R1#enable
R1#configure terminal
Enter configuration commands, one per line.  End with CNTL/Z.
R1(config)#
R1(config)#ip domain-name gns3.lab
R1(config)#
R1(config)#$sible privilege 15 secret REPLACE_WITH_YOUR_OWN_PASSWORD         
% Invalid Password length - must contain 1 to 25 characters. Password configuration failed
R1(config)#
R1(config)#ip ssh version 2
Please create RSA keys to enable SSH (and of atleast 768 bits for SSH v2).
R1(config)#
R1(config)#crypto key generate rsa modulus 2048
The name for the keys will be: R1.gns3.lab

% The key modulus size is 2048 bits
% Generating 2048 bit RSA keys, keys will be non-exportable...
[OK] (elapsed time was 15 seconds)

R1(config)#
*Dec  4 21:17:10.235: %SSH-5-ENABLED: SSH 2.0 has been enabled
R1(config)#line vty 0 4
R1(config-line)#login local
R1(config-line)#transport input ssh
R1(config-line)#exec-timeout 10 0
R1(config-line)#exit
R1(config)#
R1(config)#end
R1#
*Dec  4 21:17:30.291: %SYS-5-CONFIG_I: Configured from console by console
R1#show ip ssh
SSH Enabled - version 2.0
Authentication methods:publickey,keyboard-interactive,password
Authentication timeout: 120 secs; Authentication retries: 3
Minimum expected Diffie Hellman key size : 1024 bits
IOS Keys in SECSH format(ssh-rsa, base64 encoded):
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCYJix84+xCKeRG6bq+KR97mXBZ/PPzUlDQmIfngC4+
ESdMrpcIg08GDMgFaW5JqOBwfR1Os9AZ/smkEs+mT1EdbPgn33IGPSxiIyzhcprhURHj/AcayljO3NlZ
mSMSi5g8lTNnTD47A+Rdr3C8GeljFvyHHFI2rS1b3l6ogVeZjoc3uAbc9d/vOZEcJTd5FP6UAfXXMRKx
WmzYm9m3gaMrtcfsbNyTJ9S0gKpjdCFKk0XeoiL+KkjUB1gKsBH/A9is8x/bnG5sFRi7z8GZJSwsRo94
4G/8xvw7Ye4BGcwuQpM57O70DgbpOSCXQc4b2tktggRDfxOfxt6buEBjAeyR                    
R1#show crypto key mypubkey rsa
% Key pair was generated at: 21:17:10 UTC Dec 4 2026
Key name: R1.gns3.lab
Key type: RSA KEYS
 Storage Device: not specified
 Usage: General Purpose Key
 Key is not exportable.
 Key Data:
  30820122 300D0609 2A864886 F70D0101 01050003 82010F00 3082010A 02820101 
  0098262C 7CE3EC42 29E446E9 BABE291F 7B997059 FCF3F352 50D09887 E7802E3E 
  11274CAE 9708834F 060CC805 696E49A8 E0707D1D 4EB3D019 FEC9A412 CFA64F51 
  1D6CF827 DF72063D 2C62232C E1729AE1 5111E3FC 071ACA58 CEDCD959 9923128B 
  983C9533 674C3E3B 03E45DAF 70BC19E9 6316FC87 1C5236AD 2D5BDE5E A8815799 
  8E8737B8 06DCF5DF EF39911C 25377914 FE9401F5 D73112B1 5A6CD89B D9B781A3 
  2BB5C7EC 6CDC9327 D4B480AA 6374214A 9345DEA2 22FE2A48 D407580A B011FF03 
  D8ACF31F DB9C6E6C 1518BBCF C199252C 2C468F78 E06FFCC6 FC3B61EE 0119CC2E 
  429339EC EEF40E06 E9392097 41CE1BDA D92D8204 437F139F C6DE9BB8 406301EC 
  91020301 0001
% Key pair was generated at: 21:17:11 UTC Dec 4 2026
Key name: R1.gns3.lab.server
Key type: RSA KEYS
Temporary key
 Usage: Encryption Key
 Key is not exportable.
 Key Data:
  307C300D 06092A86 4886F70D 01010105 00036B00 30680261 00C94D1F 2C0489EA 
  7D0E22D0 6E5A016F A8EF3A16 12289BDD DA91EB72 B2A69F0A B11A4B1D 2DBB1EFA 
  4259E643 3EF3CF93 C5CD2700 EFEB8725 FCC2C67C 8C0699AB D610E943 EE0A2A4E 
  B6421FC7 05CAFB4A C0A11172 9B3D8BF9 056AA9C9 80C4C45C B7020301 0001
R1#
*Dec  4 21:18:52.863: %SSH-3-NO_MATCH: No matching hostkey algorithm found: client ssh-ed25519-cert-v01@openssh.com,ecdsa-sha2-nistp256-cert-v01@openssh.com,ecdsa-sha2-nistp384-cert-v01@openssh.com,ecdsa-sha2-nistp521-cert-v01@openssh.com,sk-ssh-ed25519-cert-v01@openssh.com,sk-ecdsa-sha2-nistp256-cert-v01@openssh.com,rsa-sha2-512-cert-v01@openssh.com,rsa-sha2-256-cert-v01@openssh.com,ssh-ed25519,ecdsa-sha2-nistp256,ecdsa-sha2-nistp384,ecdsa-sha2-nistp521,sk-ssh-ed25519@openssh.com,sk-ecdsa-sha2-nistp256@openssh.com,rsa-sha2-512,rsa-sha2-256 server ssh-rsa
R1#conf t
Enter configuration commands, one per line.  End with CNTL/Z.
R1(config)#ansible privilege 15 secret ansible                     
            ^
% Invalid input detected at '^' marker.

R1(config)#ip domain-name gns3.lab
R1(config)#username ansible privilege 15 secret ansible
R1(config)#ip ssh version 2
R1(config)#crypto key generate rsa modulus 2048
% You already have RSA keys defined named R1.gns3.lab.
% They will be replaced.

% The key modulus size is 2048 bits
% Generating 2048 bit RSA keys, keys will be non-exportable...
*Dec  4 21:22:52.419: %SSH-5-DISABLED: SSH 2.0 has been disabled
[OK] (elapsed time was 29 seconds)

R1(config)#
R1(config)#
R1(config)#
*Dec  4 21:23:21.167: %SSH-5-ENABLED: SSH 2.0 has been enabled
R1(config)#ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.1
             ^
% Invalid input detected at '^' marker.

R1(config)#exit
R1#
*Dec  4 21:23:34.475: %SYS-5-CONFIG_I: Configured from console by console
R1#ssh -o HostKeyAlgorithms=+ssh-rsa ansible@192.168.121.1
                                     ^
% Invalid input detected at '^' marker.

R1#copy run start
Destination filename [startup-config]? 
Building configuration...
[OK]
R1#wr
Building configuration...
[OK]
R1#
*Dec  4 21:38:23.707: %SYS-5-CONFIG_I: Configured from console by ansible on vty0 (192.168.121.3)
R1#show run
Building configuration...

Current configuration : 1807 bytes
!
! Last configuration change at 21:38:23 UTC Fri Dec 4 2026 by ansible
upgrade fpd auto
version 15.3
service timestamps debug datetime msec
service timestamps log datetime msec
no service password-encryption
!
hostname R1-ANSIBLE
!
boot-start-marker
boot-end-marker
!
aqm-register-fnf
!
!
no aaa new-model
no ip icmp rate-limit unreachable
!
!
!
ip dhcp excluded-address 192.168.121.1
ip dhcp excluded-address 192.168.121.10
!
ip dhcp pool GNS3-LAN
 network 192.168.121.0 255.255.255.0
 default-router 192.168.121.1 
 dns-server 8.8.8.8 
!
!
!
no ip domain lookup
ip domain name gns3.lab
ip cef
no ipv6 cef
!
multilink bundle-name authenticated
!
!
!
!
!
!
!
!         
!
username ansible privilege 15 secret 5 $1$TMnt$Awuhz8b4Wp/I37hxExnGl/
!
redundancy
!
!
ip tcp synwait-time 5
ip ssh version 2
! 
!
!
!
!
!
!
!
!
!
interface FastEthernet0/0
 description LAN_TO_SWITCH1
 ip address 192.168.121.1 255.255.255.0
 ip nat inside
 ip virtual-reassembly in
 duplex auto
 speed auto
!
interface FastEthernet0/1
 description WAN_TO_NAT1
 ip address dhcp
 ip nat outside
 ip virtual-reassembly in
 duplex auto
 speed auto
!
ip forward-protocol nd
no ip http server
no ip http secure-server
!
!
ip nat inside source list 1 interface FastEthernet0/1 overload
ip route 0.0.0.0 0.0.0.0 192.168.122.1
!
no cdp log mismatch duplex
!
!
access-list 1 permit 192.168.121.0 0.0.0.255
!
control-plane
!
!
mgcp behavior rsip-range tgcp-only
mgcp behavior comedia-role none
mgcp behavior comedia-check-media-src disable
mgcp behavior comedia-sdp-force disable
!
mgcp profile default
!
!
!
gatekeeper
 shutdown
!
!
line con 0
 exec-timeout 0 0
 privilege level 15
 logging synchronous
 stopbits 1
line aux 0
 exec-timeout 0 0
 privilege level 15
 logging synchronous
 stopbits 1
line vty 0 4
 login local
 transport input ssh
!
!
end

R1-ANSIBLE#  
