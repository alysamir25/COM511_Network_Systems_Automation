vagrant@vagrant:~/Desktop$ ls
c3725-adventerprisek9-mz.124-15.T14.image  network.desktop
c7200-adventerprisek9-mz.153-3.XB12.image  trash-can.desktop
computer.desktop                           user-home.desktop
vagrant@vagrant:~/Desktop$ ls -l
total 16
-rw-rw-r-- 1 vagrant vagrant   0 Dec  2 10:43 c3725-adventerprisek9-mz.124-15.T14.image
-rw-rw-r-- 1 vagrant vagrant   0 Dec  2 10:42 c7200-adventerprisek9-mz.153-3.XB12.image
-rw-rw-r-- 1 vagrant vagrant  90 Dec  2 10:35 computer.desktop
-rw-rw-r-- 1 vagrant vagrant  94 Dec  2 10:35 network.desktop
-rw-rw-r-- 1 vagrant vagrant 101 Dec  2 10:39 trash-can.desktop
-rw-rw-r-- 1 vagrant vagrant  91 Dec  2 10:35 user-home.desktop
vagrant@vagrant:~/Desktop$ cd /vagrant/
vagrant@vagrant:/vagrant$ ls
cloud-init.yaml       ORIGINAL_README.md  user-mapping.xml
GNS3.desktop          provisioning.sh     Vagrantfile
gns3_server.conf      README.md           x11vnc.service
gns3.service.systemd  router-images
nginx_guacamole.conf  server.xml
vagrant@vagrant:/vagrant$ cd router-images/
vagrant@vagrant:/vagrant/router-images$ ls
c3725-adventerprisek9-mz.124-15.T14.bin
c7200-adventerprisek9-mz.153-3.XB12.bin
vagrant@vagrant:/vagrant/router-images$ unzip -p c3725-adventerprisek9-mz.124-15.T14.bin > c3725-adventerprisek9-mz.124-15.T14.image
warning [c3725-adventerprisek9-mz.124-15.T14.bin]:  28328 extra bytes at beginning or within zipfile
  (attempting to process anyway)
vagrant@vagrant:/vagrant/router-images$ unzip -p c7200-adventerprisek9-mz.153-3.XB12.bin > c7200-adventerprisek9-mz.153-3.XB12.image
warning [c7200-adventerprisek9-mz.153-3.XB12.bin]:  104296 extra bytes at beginning or within zipfile
  (attempting to process anyway)
vagrant@vagrant:/vagrant/router-images$ ls
c3725-adventerprisek9-mz.124-15.T14.bin
c3725-adventerprisek9-mz.124-15.T14.image
c7200-adventerprisek9-mz.153-3.XB12.bin
c7200-adventerprisek9-mz.153-3.XB12.image
vagrant@vagrant:/vagrant/router-images$ ip add
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute 
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 08:00:27:f8:c2:eb brd ff:ff:ff:ff:ff:ff
    altname enp0s3
    inet 10.0.2.15/24 metric 100 brd 10.0.2.255 scope global dynamic eth0
       valid_lft 84411sec preferred_lft 84411sec
    inet6 fd17:625c:f037:2:a00:27ff:fef8:c2eb/64 scope global dynamic mngtmpaddr noprefixroute 
       valid_lft 86222sec preferred_lft 14222sec
    inet6 fe80::a00:27ff:fef8:c2eb/64 scope link 
       valid_lft forever preferred_lft forever
3: eth1: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP group default qlen 1000
    link/ether 08:00:27:00:1f:bf brd ff:ff:ff:ff:ff:ff
    altname enp0s8
    inet 192.168.56.10/24 brd 192.168.56.255 scope global eth1
       valid_lft forever preferred_lft forever
    inet6 fe80::a00:27ff:fe00:1fbf/64 scope link 
       valid_lft forever preferred_lft forever
4: virbr0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP group default qlen 1000
    link/ether 52:54:00:25:05:2b brd ff:ff:ff:ff:ff:ff
    inet 192.168.122.1/24 brd 192.168.122.255 scope global virbr0
       valid_lft forever preferred_lft forever
5: docker0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN group default 
    link/ether 7a:ca:af:aa:44:12 brd ff:ff:ff:ff:ff:ff
    inet 172.18.0.1/16 brd 172.18.255.255 scope global docker0
       valid_lft forever preferred_lft forever
6: gns3tap0-0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel master virbr0 state UNKNOWN group default qlen 1000
    link/ether ea:d4:65:93:f8:e6 brd ff:ff:ff:ff:ff:ff
    inet6 fe80::bcd1:6dff:febe:5cba/64 scope link 
       valid_lft forever preferred_lft forever
vagrant@vagrant:/vagrant/router-images$ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
vagrant@vagrant:/vagrant/router-images$ docker ps
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
vagrant@vagrant:/vagrant/router-images$ docker ps -a                
CONTAINER ID   IMAGE                  COMMAND                  CREATED         STATUS    PORTS     NAMES
4cdcd355eb79   gns3/ubuntu:resolute   "/gns3/init.sh sh -c…"   5 minutes ago   Created             GNS3.UbuntuDockerGuest-1.83e9c73d-e612-417e-b361-289025b4b940                                       
vagrant@vagrant:/vagrant/router-images$ docker ps -a
CONTAINER ID   IMAGE                  COMMAND                  CREATED         STATUS    PORTS     NAMES
4cdcd355eb79   gns3/ubuntu:resolute   "/gns3/init.sh sh -c…"   6 minutes ago   Created             GNS3.UbuntuDockerGuest-1.83e9c73d-e612-417e-b361-289025b4b940
vagrant@vagrant:/vagrant/router-images$ docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
vagrant@vagrant:/vagrant/router-images$ which -a docker
/usr/bin/docker
/bin/docker
vagrant@vagrant:/vagrant/router-images$ snap list | grep docker
vagrant@vagrant:/vagrant/router-images$ dpkg -l | grep -i docker
ii  docker-buildx-plugin                           0.39.1-1~ubuntu.24.04~noble                      amd64        Docker Buildx plugin extends build capabilities with BuildKit.
ii  docker-ce                                      5:29.10.1-1~ubuntu.24.04~noble                   amd64        Docker: the open-source application container engine
ii  docker-ce-cli                                  5:29.10.1-1~ubuntu.24.04~noble                   amd64        Docker CLI: the open-source application container engine
ii  docker-ce-rootless-extras                      5:29.10.1-1~ubuntu.24.04~noble                   amd64        Rootless support for Docker.
ii  docker-compose-plugin                          5.8.1-1~ubuntu.24.04~noble                       amd64        Docker Compose (V2) plugin for the Docker CLI.
vagrant@vagrant:/vagrant/router-images$ docker container prune -f
Deleted Containers:
31144d47c4c2b685092101faeacc5b6f7d7f315e54352cff1e013be1f2cd5c30
f252721d9a8bb826d1b623946027bd8821c1fe66807c82d4b788674e874d6f00
e86325a467f76c0ce5fdfba462c3c2a6cd3096ea9558fae1a99df24790e50e31
4ceeb63c4dced6fc9cc22b9f06157e91328a70bc3e2de8907366a1cceb81b609
9b4255255a3c0a59ccf20a9b2a66ffc91e358e3893532754ce3d943103f60ff5

Total reclaimed space: 20.48kB
vagrant@vagrant:/vagrant/router-images$ sudo systemctl restart docker
vagrant@vagrant:/vagrant/router-images$ docker images
                                                                                                 i Info →   U  In Use
IMAGE                                ID             DISK USAGE   CONTENT SIZE   EXTRA
adosztal/network_automation:latest   ebd79da9ff5c        995MB          232MB        
gns3/ubuntu:resolute                 e99a199b0669        266MB         67.6MB        
vagrant@vagrant:/vagrant/router-images$ killall gns3 gns3server
vagrant@vagrant:/vagrant/router-images$ sudo systemctl start gns3
vagrant@vagrant:/vagrant/router-images$ sudo systemctl stop gns3
vagrant@vagrant:/vagrant/router-images$ killall gns3 gns3server
gns3server: no process found
vagrant@vagrant:/vagrant/router-images$ sudo chown -R vagrant:vagrant ~/GNS3 /vagrant 2>/dev/null
vagrant@vagrant:/vagrant/router-images$ gns3server --daemon
vagrant@vagrant:/vagrant/router-images$ 2026-12-03 09:43:52 INFO run.py:218 GNS3 server version 2.2.61
2026-12-03 09:43:52 INFO run.py:220 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-03 09:43:52 INFO run.py:223 Config file /home/vagrant/.config/GNS3/2.2/gns3_server.conf loaded
2026-12-03 09:43:52 INFO run.py:236 HTTP authentication is enabled with username 'admin'
2026-12-03 09:43:52 INFO run.py:242 Running with Python 3.12.3 and has PID 4283
2026-12-03 09:43:52 INFO run.py:248 Using system certificate store for SSL connections
2026-12-03 09:43:52 INFO run.py:78 Current locale is en_US.UTF-8
2026-12-03 09:43:53 INFO web_server.py:349 Starting server on localhost:3080
2026-12-03 09:43:53 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-03 09:43:53 INFO __init__.py:74 Controller is starting
2026-12-03 09:43:53 INFO __init__.py:329 Installing base configs in '/home/vagrant/GNS3/configs'
2026-12-03 09:43:53 INFO __init__.py:342 Installing built-in disks in '/home/vagrant/GNS3/images/QEMU'
2026-12-03 09:43:53 INFO __init__.py:255 Comparing controller version 2.2.61 with config version 2.2.61
2026-12-03 09:43:53 INFO __init__.py:263 Built-in appliances are installed in '/home/vagrant/.local/share/GNS3/appliances'
2026-12-03 09:43:54 INFO compute.py:69 Create compute local
2026-12-03 09:43:54 INFO compute.py:369 Connecting to compute 'local'
2026-12-03 09:43:54 WARNING compute.py:372 Cannot connect to compute 'local': Cannot connect to host localhost:3080 ssl:default [Connect call failed ('127.0.0.1', 3080)]
2026-12-03 09:43:54 INFO web_server.py:247 Computing image checksums...
2026-12-03 09:43:55 INFO web_server.py:249 Finished computing image checksums
2026-12-03 09:43:59 INFO compute.py:369 Connecting to compute 'local'
2026-12-03 09:43:59 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:43:59 +0000] "GET /v2/compute/capabilities HTTP/1.1" 200 553 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-03 09:43:59 INFO notification_handler.py:50 New client has connected to compute WebSocket
2026-12-03 09:43:59 INFO compute.py:436 Connected to compute 'local' WebSocket 'http://localhost:3080/v2/compute/notifications/ws'

vagrant@vagrant:/vagrant/router-images$ 
vagrant@vagrant:/vagrant/router-images$ 2026-12-03 09:51:18 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:17 +0000] "GET /v2/version HTTP/1.1" 200 229 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:18 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:18 +0000] "GET /v2/version HTTP/1.1" 200 229 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:19 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:19 +0000] "GET /v2/version HTTP/1.1" 200 229 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:19 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:19 +0000] "GET /v2/version HTTP/1.1" 200 229 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:19 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:19 +0000] "GET /v2/version HTTP/1.1" 200 229 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:20 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:20 +0000] "GET /v2/templates HTTP/1.1" 200 6017 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:20 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:20 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:23 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:20 +0000] "GET /v2/appliances?symbol_theme=Classic HTTP/1.1" 200 1050451 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:23 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:23 +0000] "GET /v2/projects HTTP/1.1" 200 830 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:23 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:23 +0000] "GET /v2/projects HTTP/1.1" 200 830 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:23 INFO notification_handler.py:73 New client has connected to controller WebSocket
2026-12-03 09:51:25 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:23 +0000] "GET /v2/symbols/%3A/symbols/classic/router.svg/raw HTTP/1.1" 200 11038 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:26 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:25 +0000] "GET /v2/symbols/%3A/symbols/ethernet_switch.svg/raw HTTP/1.1" 200 9274 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:26 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:24 +0000] "GET /v2/symbols/%3A/symbols/vpcs_guest.svg/raw HTTP/1.1" 200 19496 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:27 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:23 +0000] "GET /v2/symbols/%3A/symbols/cloud.svg/raw HTTP/1.1" 200 27983 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:27 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:24 +0000] "GET /v2/symbols/%3A/symbols/nat.svg/raw HTTP/1.1" 200 31059 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:27 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:27 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:27 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:25 +0000] "GET /v2/symbols/%3A/symbols/hub.svg/raw HTTP/1.1" 200 7637 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:27 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:26 +0000] "GET /v2/symbols/%3A/symbols/frame_relay_switch.svg/raw HTTP/1.1" 200 10028 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:27 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:23 +0000] "GET /v2/symbols/linux_guest.svg/raw HTTP/1.1" 200 64742 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:27 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:26 +0000] "GET /v2/symbols/%3A/symbols/atm_switch.svg/raw HTTP/1.1" 200 9960 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:51:32 ERROR project_handler.py:210 Cannot load '/home/vagrant/GNS3/projects/Sirius_Network/Sirius_Network.gns3' because the server has not been started with the '--local' parameter
2026-12-03 09:51:32 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:32 +0000] "POST /v2/projects/load HTTP/1.1" 403 162 "-" "GNS3 QT Client v2.2.61"
2026-12-03 09:54:42 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:54:42 +0000] "GET /v2/computes HTTP/1.1" 200 1022 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:04:45 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:04:45 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:06:21 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:06:21 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:10:10 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:10:09 +0000] "GET /v2/computes HTTP/1.1" 200 1022 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:18:45 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:18:44 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:18:48 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:18:48 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:19:10 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:19:10 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:19:54 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:19:54 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:20:58 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:20:58 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:21:24 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:21:24 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:22:00 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:22:00 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:22:44 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:22:44 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:24:21 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:24:21 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:24:55 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:24:55 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:26:41 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:26:41 +0000] "GET /v2/computes HTTP/1.1" 200 1022 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:32:21 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:32:19 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:32:54 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:32:53 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:41:58 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:41:58 +0000] "GET /v2/computes HTTP/1.1" 200 1022 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:44:11 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:44:11 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:46:46 ERROR project_handler.py:210 Cannot load '/home/vagrant/GNS3/projects/Sirius_Network/Sirius_Network.gns3' because the server has not been started with the '--local' parameter
2026-12-03 10:46:46 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:46:46 +0000] "POST /v2/projects/load HTTP/1.1" 403 162 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:47:49 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:47:49 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:49:42 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:49:41 +0000] "GET /v2/templates HTTP/1.1" 200 6017 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:49:46 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:10:49:42 +0000] "GET /v2/appliances?symbol_theme=Classic HTTP/1.1" 200 0 "-" "GNS3 QT Client v2.2.61"
2026-12-03 10:49:46 INFO notification_handler.py:82 Client has disconnected from controller WebSocket
2026-12-03 10:49:46 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:51:23 +0000] "GET /v2/notifications/ws HTTP/1.1" 200 0 "-" "-"
2026-12-03 10:49:55 WARNING web_server.py:172 Server has got signal SIGINT, exiting...
2026-12-03 10:49:55 INFO web_server.py:115 Closing 1 websocket connections...
2026-12-03 10:49:55 INFO compute.py:462 Connection closed to compute 'local' WebSocket 'http://localhost:3080/v2/compute/notifications/ws'
2026-12-03 10:49:56 INFO notification_handler.py:59 Client has disconnected from compute WebSocket
2026-12-03 10:49:56 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:43:59 +0000] "GET /v2/compute/notifications/ws HTTP/1.1" 200 0 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-03 10:49:56 INFO __init__.py:146 Controller is stopping

