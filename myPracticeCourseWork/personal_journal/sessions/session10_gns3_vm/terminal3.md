
vagrant@vagrant:~/Desktop$ tail -F ~/.config/GNS3/2.2/gns3_server.log
2026-12-03 09:37:50 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:37:50 +0000] "GET /v2/compute/capabilities HTTP/1.1" 200 553 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-03 09:37:50 INFO notification_handler.py:50 New client has connected to compute WebSocket
2026-12-03 09:37:50 INFO compute.py:436 Connected to compute 'local' WebSocket 'http://localhost:3080/v2/compute/notifications/ws'
2026-12-03 09:39:02 WARNING web_server.py:172 Server has got signal SIGINT, exiting...
2026-12-03 09:39:02 INFO web_server.py:115 Closing 1 websocket connections...
2026-12-03 09:39:02 INFO compute.py:462 Connection closed to compute 'local' WebSocket 'http://localhost:3080/v2/compute/notifications/ws'
2026-12-03 09:39:02 INFO notification_handler.py:59 Client has disconnected from compute WebSocket
2026-12-03 09:39:02 INFO web_log.py:232 127.0.0.1 [03/Dec/2026:09:37:50 +0000] "GET /v2/compute/notifications/ws HTTP/1.1" 200 0 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-03 09:39:02 INFO __init__.py:146 Controller is stopping
2026-12-03 09:39:02 INFO run.py:278 Remove PID file /home/vagrant/.config/GNS3/2.2/gns3_server.pid
tail: '/home/vagrant/.config/GNS3/2.2/gns3_server.log' has become inaccessible: No such file or directory
tail: '/home/vagrant/.config/GNS3/2.2/gns3_server.log' has appeared;  following new file
2026-12-04 19:45:15 INFO run.py:218 GNS3 server version 2.2.61
2026-12-04 19:45:15 INFO run.py:220 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-04 19:45:15 INFO run.py:223 Config file /home/vagrant/.config/GNS3/2.2/gns3_server.conf loaded
2026-12-04 19:45:15 WARNING run.py:229 Local mode is enabled. Beware, clients will have full control on your filesystem
2026-12-04 19:45:15 INFO run.py:236 HTTP authentication is enabled with username 'admin'
2026-12-04 19:45:15 INFO run.py:242 Running with Python 3.12.3 and has PID 5558
2026-12-04 19:45:15 INFO run.py:248 Using system certificate store for SSL connections
2026-12-04 19:45:15 INFO run.py:78 Current locale is en_US.UTF-8
2026-12-04 19:45:15 INFO web_server.py:349 Starting server on localhost:3080
2026-12-04 19:45:15 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-04 19:45:15 INFO __init__.py:74 Controller is starting
2026-12-04 19:45:15 INFO __init__.py:329 Installing base configs in '/home/vagrant/GNS3/configs'
2026-12-04 19:45:15 INFO __init__.py:342 Installing built-in disks in '/home/vagrant/GNS3/images/QEMU'
2026-12-04 19:45:16 INFO __init__.py:255 Comparing controller version 2.2.61 with config version 2.2.61
2026-12-04 19:45:16 INFO __init__.py:263 Built-in appliances are installed in '/home/vagrant/.local/share/GNS3/appliances'
2026-12-04 19:45:17 INFO compute.py:69 Create compute local
2026-12-04 19:45:17 INFO compute.py:369 Connecting to compute 'local'
2026-12-04 19:45:17 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:17 +0000] "GET /v2/compute/capabilities HTTP/1.1" 200 553 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:45:17 INFO web_server.py:247 Computing image checksums...
2026-12-04 19:45:18 INFO web_server.py:249 Finished computing image checksums
2026-12-04 19:45:18 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:18 +0000] "GET /v2/version HTTP/1.1" 200 228 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:18 INFO notification_handler.py:50 New client has connected to compute WebSocket
2026-12-04 19:45:18 INFO compute.py:436 Connected to compute 'local' WebSocket 'http://localhost:3080/v2/compute/notifications/ws'
2026-12-04 19:45:18 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:18 +0000] "GET /v2/version HTTP/1.1" 200 228 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:19 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:19 +0000] "GET /v2/templates HTTP/1.1" 200 6017 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:19 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:19 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:20 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:19 +0000] "GET /v2/appliances?symbol_theme=Classic HTTP/1.1" 200 1050451 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:20 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/projects HTTP/1.1" 200 830 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:20 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/projects HTTP/1.1" 200 830 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:20 INFO notification_handler.py:73 New client has connected to controller WebSocket
2026-12-04 19:45:20 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/symbols/%3A/symbols/classic/router.svg/raw HTTP/1.1" 200 11038 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/symbols/%3A/symbols/ethernet_switch.svg/raw HTTP/1.1" 200 9274 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/symbols/%3A/symbols/cloud.svg/raw HTTP/1.1" 200 27983 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/symbols/%3A/symbols/nat.svg/raw HTTP/1.1" 200 31059 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/symbols/%3A/symbols/vpcs_guest.svg/raw HTTP/1.1" 200 19496 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/symbols/%3A/symbols/hub.svg/raw HTTP/1.1" 200 7637 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/symbols/linux_guest.svg/raw HTTP/1.1" 200 64742 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:21 +0000] "GET /v2/symbols/%3A/symbols/frame_relay_switch.svg/raw HTTP/1.1" 200 10028 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:21 +0000] "GET /v2/symbols/%3A/symbols/atm_switch.svg/raw HTTP/1.1" 200 9960 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:45:25 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:25 +0000] "GET /v2/gns3vm HTTP/1.1" 200 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:03 INFO server_handler.py:53 Start shutting down the server
2026-12-04 19:46:03 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:03 +0000] "POST /v2/shutdown HTTP/1.1" 201 155 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:03 INFO web_server.py:115 Closing 2 websocket connections...
2026-12-04 19:46:03 INFO compute.py:462 Connection closed to compute 'local' WebSocket 'http://localhost:3080/v2/compute/notifications/ws'
2026-12-04 19:46:03 INFO notification_handler.py:82 Client has disconnected from controller WebSocket
2026-12-04 19:46:03 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:20 +0000] "GET /v2/notifications/ws HTTP/1.1" 200 360 "-" "-"
2026-12-04 19:46:04 INFO notification_handler.py:59 Client has disconnected from compute WebSocket
2026-12-04 19:46:04 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:45:18 +0000] "GET /v2/compute/notifications/ws HTTP/1.1" 200 0 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:46:04 INFO __init__.py:146 Controller is stopping
2026-12-04 19:46:04 INFO run.py:278 Remove PID file /home/vagrant/.config/GNS3/2.2/gns3_server.pid
tail: '/home/vagrant/.config/GNS3/2.2/gns3_server.log' has become inaccessible: No such file or directory
tail: '/home/vagrant/.config/GNS3/2.2/gns3_server.log' has appeared;  following new file
2026-12-04 19:46:06 INFO run.py:218 GNS3 server version 2.2.61
2026-12-04 19:46:06 INFO run.py:220 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-04 19:46:06 INFO run.py:223 Config file /home/vagrant/.config/GNS3/2.2/gns3_server.conf loaded
2026-12-04 19:46:06 WARNING run.py:229 Local mode is enabled. Beware, clients will have full control on your filesystem
2026-12-04 19:46:06 INFO run.py:236 HTTP authentication is enabled with username 'admin'
2026-12-04 19:46:06 INFO run.py:242 Running with Python 3.12.3 and has PID 5576
2026-12-04 19:46:06 INFO run.py:248 Using system certificate store for SSL connections
2026-12-04 19:46:06 INFO run.py:78 Current locale is en_US.UTF-8
2026-12-04 19:46:06 INFO web_server.py:349 Starting server on 127.0.0.1:3080
2026-12-04 19:46:06 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-04 19:46:06 INFO __init__.py:74 Controller is starting
2026-12-04 19:46:06 INFO __init__.py:329 Installing base configs in '/home/vagrant/GNS3/configs'
2026-12-04 19:46:06 INFO __init__.py:342 Installing built-in disks in '/home/vagrant/GNS3/images/QEMU'
2026-12-04 19:46:06 INFO __init__.py:255 Comparing controller version 2.2.61 with config version 2.2.61
2026-12-04 19:46:06 INFO __init__.py:263 Built-in appliances are installed in '/home/vagrant/.local/share/GNS3/appliances'
2026-12-04 19:46:06 INFO compute.py:69 Create compute local
2026-12-04 19:46:06 INFO compute.py:369 Connecting to compute 'local'
2026-12-04 19:46:06 WARNING compute.py:372 Cannot connect to compute 'local': Cannot connect to host 127.0.0.1:3080 ssl:default [Connect call failed ('127.0.0.1', 3080)]
2026-12-04 19:46:06 INFO web_server.py:247 Computing image checksums...
2026-12-04 19:46:07 INFO web_server.py:249 Finished computing image checksums
2026-12-04 19:46:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:07 +0000] "GET /v2/version HTTP/1.1" 200 228 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:07 +0000] "GET /v2/version HTTP/1.1" 200 228 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:07 +0000] "GET /v2/version HTTP/1.1" 200 228 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:07 +0000] "GET /v2/version HTTP/1.1" 200 228 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:07 +0000] "GET /v2/templates HTTP/1.1" 200 6017 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:07 +0000] "GET /v2/computes HTTP/1.1" 200 584 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:07 +0000] "GET /v2/appliances?symbol_theme=Classic HTTP/1.1" 200 1050451 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/gns3vm HTTP/1.1" 200 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/projects HTTP/1.1" 200 830 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO notification_handler.py:73 New client has connected to controller WebSocket
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/templates HTTP/1.1" 200 6017 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/computes HTTP/1.1" 200 584 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/appliances?symbol_theme=Classic HTTP/1.1" 200 1050451 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/gns3vm HTTP/1.1" 200 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/projects HTTP/1.1" 200 830 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/version HTTP/1.1" 200 228 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:08 +0000] "GET /v2/gns3vm HTTP/1.1" 200 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:09 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:09 +0000] "GET /v2/computes HTTP/1.1" 200 584 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:11 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:11 +0000] "GET /v2/computes HTTP/1.1" 200 584 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:11 INFO compute.py:369 Connecting to compute 'local'
2026-12-04 19:46:11 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:11 +0000] "GET /v2/compute/capabilities HTTP/1.1" 200 553 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:46:11 INFO notification_handler.py:50 New client has connected to compute WebSocket
2026-12-04 19:46:11 INFO compute.py:436 Connected to compute 'local' WebSocket 'http://127.0.0.1:3080/v2/compute/notifications/ws'
2026-12-04 19:46:33 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:33 +0000] "GET /v2/templates HTTP/1.1" 200 6017 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:33 +0000] "GET /v2/appliances?symbol_theme=Classic HTTP/1.1" 200 1050451 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:34 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-04 19:46:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:34 +0000] "PUT /v2/gns3vm HTTP/1.1" 201 383 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:46:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:46:34 +0000] "GET /v2/version HTTP/1.1" 200 228 "-" "GNS3 QT Client v2.2.61"
^C
vagrant@vagrant:~/Desktop$ pgrep -af gns3server
5576 /usr/share/gns3/gns3-server/bin/python /usr/bin/gns3server --local --log=/home/vagrant/.config/GNS3/2.2/gns3_server.log --pid=/home/vagrant/.config/GNS3/2.2/gns3_server.pid
vagrant@vagrant:~/Desktop$ sudo ss -ltnp | grep ':3080'
LISTEN 0      100        127.0.0.1:3080      0.0.0.0:*    users:(("gns3server",pid=5576,fd=14))                 
vagrant@vagrant:~/Desktop$ tail -F ~/.config/GNS3/2.2/gns3_server.log
2026-12-04 19:47:59 INFO nio_udp.py:74 NIO UDP udp-71e6f88c-b727-4d11-ab16-32445cd0d6f0 created with lport=10006, rhost=127.0.0.1, rport=10007
2026-12-04 19:47:59 INFO router.py:1297 Router "R1" [db399ebf-b225-4110-b828-1a6697991d84]: NIO udp-71e6f88c-b727-4d11-ab16-32445cd0d6f0 bound to port 0/1
2026-12-04 19:47:59 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:47:59 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/dynamips/nodes/db399ebf-b225-4110-b828-1a6697991d84/adapters/0/ports/1/nio HTTP/1.1" 201 383 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:47:59 INFO cloud.py:396 Cloud "NAT1" [584d7c0b-31ff-49cf-84c3-85838ac8b7cd]: NIO NIO UDP bound to port 0
2026-12-04 19:47:59 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:47:59 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/nat/nodes/584d7c0b-31ff-49cf-84c3-85838ac8b7cd/adapters/0/ports/0/nio HTTP/1.1" 201 378 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:47:59 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:47:56 +0000] "POST /v2/projects/load HTTP/1.1" 201 752 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:47:59 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:47:59 +0000] "GET /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes HTTP/1.1" 200 11537 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:48:00 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:48:00 +0000] "GET /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links HTTP/1.1" 200 4453 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:48:00 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:48:00 +0000] "GET /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/drawings HTTP/1.1" 200 1493 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:48:00 INFO project_handler.py:272 New client has connected to the notification stream for project ID '83e9c73d-e612-417e-b361-289025b4b940' (WebSocket method)
2026-12-04 19:49:19 INFO docker_vm.py:1153 Docker container "UbuntuDockerGuest-1" [2dd1fec9-e4b6-4291-969f-c0ec04363976]: number of Ethernet adapters changed to 1
2026-12-04 19:49:19 INFO docker_vm.py:189 Docker container "UbuntuDockerGuest-1" [2dd1fec9-e4b6-4291-969f-c0ec04363976]: MAC address changed to 02:42:d1:fe:c9:00
2026-12-04 19:49:20 INFO __init__.py:151 Connected to Docker daemon version 29.10.1 using API version 1.44
2026-12-04 19:49:20 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 19:49:21 INFO docker_vm.py:487 Docker container 'UbuntuDockerGuest-1' [2dd1fec9-e4b6-4291-969f-c0ec04363976] created
2026-12-04 19:49:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:19 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 201 992 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:49:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:19 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/dc662512-6cff-417a-ac9e-caa3cf642ea7 HTTP/1.1" 201 2013 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:49:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:21 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976 HTTP/1.1" 200 997 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:49:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:21 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976 HTTP/1.1" 200 2087 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:49:22 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:22 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:49:41 INFO __init__.py:116 Installing Docker resources in '/home/vagrant/.local/share/GNS3/docker'
2026-12-04 19:49:41 INFO __init__.py:86 Installing busybox from '/usr/bin/busybox' to '/home/vagrant/.local/share/GNS3/docker/bin/busybox'
2026-12-04 19:49:44 INFO base_node.py:702 Starting new uBridge hypervisor 127.0.0.1:44113
2026-12-04 19:49:44 INFO hypervisor.py:169 starting ubridge: ['/usr/bin/ubridge', '-H', '127.0.0.1:44113']
2026-12-04 19:49:44 INFO hypervisor.py:171 logging to /home/vagrant/GNS3/projects/Sirius_Network/project-files/docker/2dd1fec9-e4b6-4291-969f-c0ec04363976/ubridge.log
2026-12-04 19:49:44 INFO hypervisor.py:179 ubridge started PID=5858
2026-12-04 19:49:44 INFO base_node.py:705 Hypervisor 127.0.0.1:44113 has successfully started
2026-12-04 19:49:44 INFO ubridge_hypervisor.py:83 Connected to uBridge hypervisor on 127.0.0.1:44113 after 0.2161 seconds
2026-12-04 19:49:44 INFO docker_vm.py:1013 Created adapter 0 with MAC address 02:42:d1:fe:c9:00 in namespace 5746
2026-12-04 19:49:45 INFO docker_vm.py:586 Docker container 'UbuntuDockerGuest-1' [gns3/ubuntu:resolute] started listen for telnet on 5005
2026-12-04 19:49:45 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:41 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976/start HTTP/1.1" 204 189 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:49:45 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:41 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976/start HTTP/1.1" 200 2093 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:49:56 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:56 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ports/udp HTTP/1.1" 201 244 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:49:56 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:56 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ports/udp HTTP/1.1" 201 244 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:49:56 INFO docker_vm.py:1055 Docker container 'UbuntuDockerGuest-1' [2dd1fec9-e4b6-4291-969f-c0ec04363976]: NIO UDP added to adapter 0
2026-12-04 19:49:56 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:56 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976/adapters/0/ports/0/nio HTTP/1.1" 201 381 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:49:56 INFO ethernet_switch.py:275 Ethernet switch "Switch1" [955c736c-2cd4-47df-925b-25d4762250bd]: NIO udp-7dd0bc63-d3ca-43c8-abf4-0da0c5ef3a02 bound to port 2
2026-12-04 19:49:56 INFO ethernet_switch.py:365 Ethernet switch "Switch1" [955c736c-2cd4-47df-925b-25d4762250bd]: port 2 set as an access port in VLAN 1
2026-12-04 19:49:56 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:56 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ethernet_switch/nodes/955c736c-2cd4-47df-925b-25d4762250bd/adapters/0/ports/2/nio HTTP/1.1" 201 390 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:49:56 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:56 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links HTTP/1.1" 201 1292 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:49:57 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:56 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/af4152a8-3dfd-490f-89a5-9f0dbfbb79e5 HTTP/1.1" 201 1382 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:49:57 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:49:57 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/af4152a8-3dfd-490f-89a5-9f0dbfbb79e5 HTTP/1.1" 201 1462 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:52:20 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:20 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/af4152a8-3dfd-490f-89a5-9f0dbfbb79e5 HTTP/1.1" 201 1462 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:52:23 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:23 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/af4152a8-3dfd-490f-89a5-9f0dbfbb79e5 HTTP/1.1" 201 1462 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:52:28 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:28 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/af4152a8-3dfd-490f-89a5-9f0dbfbb79e5 HTTP/1.1" 201 1462 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:52:29 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:29 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976 HTTP/1.1" 200 997 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:52:29 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:29 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976 HTTP/1.1" 200 2087 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:52:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:32 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/af4152a8-3dfd-490f-89a5-9f0dbfbb79e5 HTTP/1.1" 201 1465 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:52:35 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:35 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976 HTTP/1.1" 200 997 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:52:35 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:35 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/2dd1fec9-e4b6-4291-969f-c0ec04363976 HTTP/1.1" 200 2086 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:52:36 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:36 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:52:39 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:52:39 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:53:39 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:53:39 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:54:31 INFO router.py:110 Creating a new ghost IOS instance
2026-12-04 19:54:32 INFO router.py:489 Router "Ghost" [a324ebb9-b63a-4924-a5db-b006d79955ef]: has a new IOS image set: "/home/vagrant/GNS3/images/IOS/c7200-adventerprisek9-mz.153-3.XB12.image"
2026-12-04 19:54:32 INFO router.py:850 Router "Ghost" [a324ebb9-b63a-4924-a5db-b006d79955ef]: ghost status set to 1
2026-12-04 19:54:32 INFO router.py:810 Router "Ghost" [a324ebb9-b63a-4924-a5db-b006d79955ef]: ghost file set to "/home/vagrant/GNS3/projects/Sirius_Network/project-files/dynamips/c7200-adventerprisek9-mz.153-3.XB12.image-512.ghost"
2026-12-04 19:54:32 INFO router.py:516 Router "Ghost" [a324ebb9-b63a-4924-a5db-b006d79955ef]: RAM updated from 128MB to 512MB
2026-12-04 19:54:45 INFO base_node.py:878 VPCS: 'PC1' [4f2036c2-a49b-4849-9541-97acfa15b87b]:local UDP tunnel created between port 10012 and 10013
2026-12-04 19:54:45 INFO vpcs_vm.py:228 Starting VPCS: ['/usr/bin/vpcs', '-p', '5004', '-m', '0', '-i', '1', '-F', '-R', '-s', '10012', '-c', '10013', '-t', '127.0.0.1', 'startup.vpc']
2026-12-04 19:54:45 INFO vpcs_vm.py:230 Logging to /home/vagrant/GNS3/projects/Sirius_Network/project-files/vpcs/4f2036c2-a49b-4849-9541-97acfa15b87b/vpcs.log
2026-12-04 19:54:45 INFO base_node.py:702 Starting new uBridge hypervisor 127.0.0.1:38319
2026-12-04 19:54:45 INFO hypervisor.py:169 starting ubridge: ['/usr/bin/ubridge', '-H', '127.0.0.1:38319']
2026-12-04 19:54:45 INFO hypervisor.py:171 logging to /home/vagrant/GNS3/projects/Sirius_Network/project-files/vpcs/4f2036c2-a49b-4849-9541-97acfa15b87b/ubridge.log
2026-12-04 19:54:45 INFO hypervisor.py:179 ubridge started PID=6273
2026-12-04 19:54:45 INFO base_node.py:705 Hypervisor 127.0.0.1:38319 has successfully started
2026-12-04 19:54:45 INFO ubridge_hypervisor.py:83 Connected to uBridge hypervisor on 127.0.0.1:38319 after 0.2427 seconds
2026-12-04 19:54:46 INFO vpcs_vm.py:249 VPCS instance PC1 started PID=6266
2026-12-04 19:54:46 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:54:45 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/vpcs/nodes/4f2036c2-a49b-4849-9541-97acfa15b87b/start HTTP/1.1" 200 670 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:54:46 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:54:45 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/4f2036c2-a49b-4849-9541-97acfa15b87b/start HTTP/1.1" 200 1548 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:54:54 INFO router.py:298 router "Ghost" [a324ebb9-b63a-4924-a5db-b006d79955ef] has been started
2026-12-04 19:54:55 INFO router.py:328 Router "Ghost" [a324ebb9-b63a-4924-a5db-b006d79955ef] has been stopped
2026-12-04 19:54:55 INFO router.py:1644 Router "Ghost" [a324ebb9-b63a-4924-a5db-b006d79955ef] has been deleted (including associated files)
2026-12-04 19:54:55 INFO router.py:850 Router "R1" [db399ebf-b225-4110-b828-1a6697991d84]: ghost status set to 2
2026-12-04 19:54:55 INFO router.py:810 Router "R1" [db399ebf-b225-4110-b828-1a6697991d84]: ghost file set to "/home/vagrant/GNS3/projects/Sirius_Network/project-files/dynamips/c7200-adventerprisek9-mz.153-3.XB12.image-512.ghost"
2026-12-04 19:54:55 INFO router.py:298 router "R1" [db399ebf-b225-4110-b828-1a6697991d84] has been started
2026-12-04 19:54:55 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:54:31 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/dynamips/nodes/db399ebf-b225-4110-b828-1a6697991d84/start HTTP/1.1" 204 191 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 19:54:55 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:54:31 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/db399ebf-b225-4110-b828-1a6697991d84/start HTTP/1.1" 200 2832 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:54:55 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:54:55 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:55:16 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:55:16 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:59:26 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:59:25 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/675cd711-66ef-4e00-a5f5-9055cb878f28 HTTP/1.1" 201 1466 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:59:29 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:59:28 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/4ed80656-4d42-488f-aa3b-bacfa2f50844 HTTP/1.1" 201 1466 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:59:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:59:31 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/drawings/2b0374c0-ad4b-43b5-b3a4-79ca23c5c5be HTTP/1.1" 201 609 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:59:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:59:32 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/drawings/2b0374c0-ad4b-43b5-b3a4-79ca23c5c5be HTTP/1.1" 201 609 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:59:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:59:34 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/drawings/bc900849-e0c5-491f-b3ee-3df443fc8a1b HTTP/1.1" 201 611 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:59:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:59:34 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/drawings/bc900849-e0c5-491f-b3ee-3df443fc8a1b HTTP/1.1" 201 611 "-" "GNS3 QT Client v2.2.61"
2026-12-04 19:59:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:19:59:34 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:02:28 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:02:27 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/4f2036c2-a49b-4849-9541-97acfa15b87b HTTP/1.1" 200 1622 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:06:21 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:06:21 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:08:25 INFO router.py:1605 saving startup-config to /home/vagrant/GNS3/projects/Sirius_Network/project-files/dynamips/db399ebf-b225-4110-b828-1a6697991d84/configs/i1_startup-config.cfg
2026-12-04 20:08:25 INFO router.py:1616 saving private-config to /home/vagrant/GNS3/projects/Sirius_Network/project-files/dynamips/db399ebf-b225-4110-b828-1a6697991d84/configs/i1_private-config.cfg
2026-12-04 20:08:34 INFO docker_vm.py:1153 Docker container "NetworkAutomation-1" [8a44251c-0e4a-4e2e-a192-9f16d31bd14a]: number of Ethernet adapters changed to 1
2026-12-04 20:08:34 INFO docker_vm.py:189 Docker container "NetworkAutomation-1" [8a44251c-0e4a-4e2e-a192-9f16d31bd14a]: MAC address changed to 02:42:44:25:1c:00
2026-12-04 20:08:35 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 20:08:56 INFO docker_vm.py:1153 Docker container "NetworkAutomation-2" [fc534d2a-626b-46f7-98de-53062e135896]: number of Ethernet adapters changed to 1
2026-12-04 20:08:56 INFO docker_vm.py:189 Docker container "NetworkAutomation-2" [fc534d2a-626b-46f7-98de-53062e135896]: MAC address changed to 02:42:53:4d:2a:00
2026-12-04 20:08:56 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 20:09:15 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:09:15 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:09:30 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:09:29 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/95c8d2f9-d6ff-4d67-b930-ff39c03e79df HTTP/1.1" 201 1463 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:09:41 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:09:40 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/drawings/d77c91cf-54e9-488f-8393-5fbc8ae2b238 HTTP/1.1" 201 610 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:09:42 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:09:41 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/drawings/d77c91cf-54e9-488f-8393-5fbc8ae2b238 HTTP/1.1" 201 610 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:09:53 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:09:52 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/af4152a8-3dfd-490f-89a5-9f0dbfbb79e5 HTTP/1.1" 201 1465 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:10:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:10:07 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/675cd711-66ef-4e00-a5f5-9055cb878f28 HTTP/1.1" 201 1467 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:10:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:10:08 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:10:19 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:10:19 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/nat/nodes/584d7c0b-31ff-49cf-84c3-85838ac8b7cd HTTP/1.1" 200 559 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:10:20 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:10:19 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/584d7c0b-31ff-49cf-84c3-85838ac8b7cd HTTP/1.1" 200 1646 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:10:24 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:10:24 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:11:27 INFO docker_vm.py:1153 Docker container "NetworkAutomation-3" [f20e7de3-7fa7-4b12-aa97-1ef9a68a5713]: number of Ethernet adapters changed to 1
2026-12-04 20:11:27 INFO docker_vm.py:189 Docker container "NetworkAutomation-3" [f20e7de3-7fa7-4b12-aa97-1ef9a68a5713]: MAC address changed to 02:42:0e:7d:e3:00
2026-12-04 20:11:28 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:11:28 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:11:28 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 20:12:25 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:12:25 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:13:35 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 539, in start
    message, payload = await protocol.read()  # type: ignore[union-attr]
                       ^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/streams.py", line 707, in read
    await self._waiter
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 218, in http_query
    response = await self._session.request(method,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 788, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 766, in _connect_and_send_request
    await resp.start(conn)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 534, in start
    with self._timer:
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/helpers.py", line 713, in __exit__
    raise asyncio.TimeoutError from exc_val
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 51, in create
    container = await docker_manager.create_node(request.json.pop("name"),
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/base_manager.py", line 259, in create_node
    await node.create()
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 465, in create
    result = await self.manager.query("POST", f"containers/create?name={self.docker_name}", data=params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 183, in query
    response = await self.http_query(method, path, data=data, params=params)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 227, in http_query
    raise DockerError("Docker timeout " + method + " " + path)
gns3server.compute.docker.docker_error.DockerError: Docker timeout POST containers/create?name=GNS3.NetworkAutomation-1.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:13:37 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:08:34 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 409 400 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:13:38 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:08:34 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/88791098-15dd-4266-b867-693d680e9014 HTTP/1.1" 409 371 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:13:38 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:13:38 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:13:57 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 539, in start
    message, payload = await protocol.read()  # type: ignore[union-attr]
                       ^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/streams.py", line 707, in read
    await self._waiter
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 218, in http_query
    response = await self._session.request(method,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 788, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 766, in _connect_and_send_request
    await resp.start(conn)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 534, in start
    with self._timer:
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/helpers.py", line 713, in __exit__
    raise asyncio.TimeoutError from exc_val
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 51, in create
    container = await docker_manager.create_node(request.json.pop("name"),
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/base_manager.py", line 259, in create_node
    await node.create()
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 465, in create
    result = await self.manager.query("POST", f"containers/create?name={self.docker_name}", data=params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 183, in query
    response = await self.http_query(method, path, data=data, params=params)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 227, in http_query
    raise DockerError("Docker timeout " + method + " " + path)
gns3server.compute.docker.docker_error.DockerError: Docker timeout POST containers/create?name=GNS3.NetworkAutomation-2.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:13:57 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:08:56 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 409 400 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:13:58 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:08:56 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/88791098-15dd-4266-b867-693d680e9014 HTTP/1.1" 409 371 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:16:28 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 539, in start
    message, payload = await protocol.read()  # type: ignore[union-attr]
                       ^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/streams.py", line 707, in read
    await self._waiter
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 218, in http_query
    response = await self._session.request(method,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 788, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 766, in _connect_and_send_request
    await resp.start(conn)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 534, in start
    with self._timer:
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/helpers.py", line 713, in __exit__
    raise asyncio.TimeoutError from exc_val
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 51, in create
    container = await docker_manager.create_node(request.json.pop("name"),
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/base_manager.py", line 259, in create_node
    await node.create()
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 465, in create
    result = await self.manager.query("POST", f"containers/create?name={self.docker_name}", data=params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 183, in query
    response = await self.http_query(method, path, data=data, params=params)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 227, in http_query
    raise DockerError("Docker timeout " + method + " " + path)
gns3server.compute.docker.docker_error.DockerError: Docker timeout POST containers/create?name=GNS3.NetworkAutomation-3.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:16:28 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:11:27 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 409 400 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:16:28 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:11:27 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/88791098-15dd-4266-b867-693d680e9014 HTTP/1.1" 409 371 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:17:26 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:17:26 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:17:27 INFO docker_vm.py:1153 Docker container "NetworkAutomation-4" [c278d8e0-28ae-400c-a2b3-8b8cb07fc1a8]: number of Ethernet adapters changed to 1
2026-12-04 20:17:27 INFO docker_vm.py:189 Docker container "NetworkAutomation-4" [c278d8e0-28ae-400c-a2b3-8b8cb07fc1a8]: MAC address changed to 02:42:78:d8:e0:00
2026-12-04 20:17:37 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 20:22:37 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 539, in start
    message, payload = await protocol.read()  # type: ignore[union-attr]
                       ^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/streams.py", line 707, in read
    await self._waiter
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 218, in http_query
    response = await self._session.request(method,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 788, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 766, in _connect_and_send_request
    await resp.start(conn)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 534, in start
    with self._timer:
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/helpers.py", line 713, in __exit__
    raise asyncio.TimeoutError from exc_val
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 51, in create
    container = await docker_manager.create_node(request.json.pop("name"),
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/base_manager.py", line 259, in create_node
    await node.create()
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 465, in create
    result = await self.manager.query("POST", f"containers/create?name={self.docker_name}", data=params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 183, in query
    response = await self.http_query(method, path, data=data, params=params)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 227, in http_query
    raise DockerError("Docker timeout " + method + " " + path)
gns3server.compute.docker.docker_error.DockerError: Docker timeout POST containers/create?name=GNS3.NetworkAutomation-4.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:22:39 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:17:26 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 409 400 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:22:40 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:17:24 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/88791098-15dd-4266-b867-693d680e9014 HTTP/1.1" 409 371 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:22:41 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:22:40 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:23:45 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:23:45 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:31:28 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:31:27 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:42:35 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:42:35 +0000] "GET /v2/gns3vm HTTP/1.1" 200 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:42:37 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:42:37 +0000] "GET /v2/iou_license HTTP/1.1" 200 240 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:42:40 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-04 20:42:40 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:42:38 +0000] "GET /v2/gns3vm/engines HTTP/1.1" 200 1317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:42:41 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:42:40 +0000] "GET /v2/gns3vm/engines/vmware/vms HTTP/1.1" 200 203 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:42:54 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:42:53 +0000] "GET /v2/compute/docker/images HTTP/1.1" 200 393 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:42:54 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:42:53 +0000] "GET /v2/computes/local/docker/images HTTP/1.1" 200 411 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:43:02 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:43:02 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:44:16 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:44:15 +0000] "GET /v2/symbols/%3A/symbols/docker_guest.svg/raw HTTP/1.1" 200 26605 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:44:33 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:44:31 +0000] "POST /v2/templates HTTP/1.1" 201 876 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:44:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:44:34 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:44:37 INFO docker_vm.py:1153 Docker container "NetworkAutomationUpdated-1" [b935fbf2-e22f-4ff0-be6a-102683afb7c6]: number of Ethernet adapters changed to 1
2026-12-04 20:44:37 INFO docker_vm.py:189 Docker container "NetworkAutomationUpdated-1" [b935fbf2-e22f-4ff0-be6a-102683afb7c6]: MAC address changed to 02:42:35:fb:f2:00
2026-12-04 20:44:37 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 20:45:47 WARNING symbols.py:134 Could not retrieve symbol 'juniper-vmx.svg', returning default symbol...
2026-12-04 20:45:48 WARNING symbols.py:134 Could not retrieve symbol 'fortinet.svg', returning default symbol...
2026-12-04 20:45:50 WARNING symbols.py:134 Could not retrieve symbol 'innovaphone-ap-icon.jpg', returning default symbol...
2026-12-04 20:45:51 WARNING symbols.py:134 Could not retrieve symbol '6wind.svg', returning default symbol...
2026-12-04 20:45:51 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:46 +0000] "GET /v2/symbols/juniper-vmx.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:45:51 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:47 +0000] "GET /v2/symbols/fortinet.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:45:51 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:50 +0000] "GET /v2/symbols/6wind.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:45:51 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:48 +0000] "GET /v2/symbols/innovaphone-ap-icon.jpg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:45:53 WARNING symbols.py:134 Could not retrieve symbol 'firefox.svg', returning default symbol...
2026-12-04 20:45:54 WARNING symbols.py:134 Could not retrieve symbol 'mgmt_station.svg', returning default symbol...
2026-12-04 20:45:56 WARNING symbols.py:134 Could not retrieve symbol 'innovaphone-pbx-green.png', returning default symbol...
2026-12-04 20:45:56 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:48 +0000] "GET /v2/symbols/%3A/symbols/classic/qemu_guest.svg/raw HTTP/1.1" 200 45563 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:45:58 WARNING symbols.py:134 Could not retrieve symbol 'juniper-vqfx.svg', returning default symbol...
2026-12-04 20:45:58 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:53 +0000] "GET /v2/symbols/%3A/symbols/classic/firewall.svg/raw HTTP/1.1" 200 9627 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:45:58 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:51 +0000] "GET /v2/symbols/firefox.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:45:59 WARNING symbols.py:134 Could not retrieve symbol 'loadbalancer.svg', returning default symbol...
2026-12-04 20:46:02 WARNING symbols.py:134 Could not retrieve symbol 'pan-vm-fw.svg', returning default symbol...
2026-12-04 20:46:02 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:53 +0000] "GET /v2/symbols/mgmt_station.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:02 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:54 +0000] "GET /v2/symbols/innovaphone-pbx-green.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:02 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:54 +0000] "GET /v2/symbols/%3A/symbols/classic/multilayer_switch.svg/raw HTTP/1.1" 200 21518 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:03 WARNING symbols.py:134 Could not retrieve symbol 'asterfusion-vAsterNOS.svg', returning default symbol...
2026-12-04 20:46:04 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:56 +0000] "GET /v2/symbols/juniper-vqfx.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:04 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:45:58 +0000] "GET /v2/symbols/loadbalancer.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:05 WARNING symbols.py:134 Could not retrieve symbol 'cisco-fmcv.svg', returning default symbol...
2026-12-04 20:46:06 WARNING symbols.py:134 Could not retrieve symbol 'packetfence2.png', returning default symbol...
2026-12-04 20:46:08 WARNING symbols.py:134 Could not retrieve symbol 'microsoft.svg', returning default symbol...
2026-12-04 20:46:08 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:00 +0000] "GET /v2/symbols/pan-vm-fw.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:09 WARNING symbols.py:134 Could not retrieve symbol 'steelhead-vcx.png', returning default symbol...
2026-12-04 20:46:09 WARNING symbols.py:134 Could not retrieve symbol 'vRIN.svg', returning default symbol...
2026-12-04 20:46:09 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:02 +0000] "GET /v2/symbols/%3A/symbols/classic/docker_guest.svg/raw HTTP/1.1" 200 26605 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:09 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:02 +0000] "GET /v2/symbols/asterfusion-vAsterNOS.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:09 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:04 +0000] "GET /v2/symbols/cisco-fmcv.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:09 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:05 +0000] "GET /v2/symbols/packetfence2.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:09 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:06 +0000] "GET /v2/symbols/microsoft.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:09 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:08 +0000] "GET /v2/symbols/steelhead-vcx.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:09 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:09 +0000] "GET /v2/symbols/vRIN.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:10 WARNING symbols.py:134 Could not retrieve symbol 'shieldedtux.png', returning default symbol...
2026-12-04 20:46:11 WARNING symbols.py:134 Could not retrieve symbol 'vyos.svg', returning default symbol...
2026-12-04 20:46:12 WARNING symbols.py:134 Could not retrieve symbol 'router_red.svg', returning default symbol...
2026-12-04 20:46:12 WARNING symbols.py:134 Could not retrieve symbol 'AlpiNet.svg', returning default symbol...
2026-12-04 20:46:12 WARNING symbols.py:134 Could not retrieve symbol 'home-assistant-logomark-color-on-light.svg', returning default symbol...
2026-12-04 20:46:13 WARNING symbols.py:134 Could not retrieve symbol 'parrotlogo.png', returning default symbol...
2026-12-04 20:46:13 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:09 +0000] "GET /v2/symbols/shieldedtux.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:14 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:10 +0000] "GET /v2/symbols/vyos.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:14 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:11 +0000] "GET /v2/symbols/router_red.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:14 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:12 +0000] "GET /v2/symbols/AlpiNet.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:14 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:12 +0000] "GET /v2/symbols/home-assistant-logomark-color-on-light.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:14 WARNING symbols.py:134 Could not retrieve symbol 'rpi.png', returning default symbol...
2026-12-04 20:46:15 WARNING symbols.py:134 Could not retrieve symbol 'alpine-virt-qemu.svg', returning default symbol...
2026-12-04 20:46:15 WARNING symbols.py:134 Could not retrieve symbol 'stormshield.png', returning default symbol...
2026-12-04 20:46:17 WARNING symbols.py:134 Could not retrieve symbol 'mgmt_station_docker.svg', returning default symbol...
2026-12-04 20:46:22 WARNING symbols.py:134 Could not retrieve symbol 'opennac.png', returning default symbol...
2026-12-04 20:46:22 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:13 +0000] "GET /v2/symbols/parrotlogo.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:23 WARNING symbols.py:134 Could not retrieve symbol 'securityonion-logo.png', returning default symbol...
2026-12-04 20:46:23 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:14 +0000] "GET /v2/symbols/rpi.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:23 WARNING symbols.py:134 Could not retrieve symbol 'cisco-ise.svg', returning default symbol...
2026-12-04 20:46:24 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:24 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:24 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:14 +0000] "GET /v2/symbols/alpine-virt-qemu.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:24 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:15 +0000] "GET /v2/symbols/stormshield.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:24 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:15 +0000] "GET /v2/symbols/mgmt_station_docker.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:24 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:17 +0000] "GET /v2/symbols/opennac.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:24 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:22 +0000] "GET /v2/symbols/securityonion-logo.png/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:46:24 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:46:23 +0000] "GET /v2/symbols/cisco-ise.svg/raw HTTP/1.1" 200 18844 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:47:33 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:47:33 +0000] "DELETE /v2/templates/88791098-15dd-4266-b867-693d680e9014 HTTP/1.1" 204 154 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:48:31 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:48:30 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/675cd711-66ef-4e00-a5f5-9055cb878f28 HTTP/1.1" 201 1467 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:49:12 INFO docker_vm.py:1153 Docker container "NetworkAutomationUpdated-2" [a7748276-7e79-48be-b085-e2966b86138e]: number of Ethernet adapters changed to 1
2026-12-04 20:49:12 INFO docker_vm.py:189 Docker container "NetworkAutomationUpdated-2" [a7748276-7e79-48be-b085-e2966b86138e]: MAC address changed to 02:42:74:82:76:00
2026-12-04 20:49:13 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 20:49:38 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 539, in start
    message, payload = await protocol.read()  # type: ignore[union-attr]
                       ^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/streams.py", line 707, in read
    await self._waiter
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 218, in http_query
    response = await self._session.request(method,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 788, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 766, in _connect_and_send_request
    await resp.start(conn)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 534, in start
    with self._timer:
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/helpers.py", line 713, in __exit__
    raise asyncio.TimeoutError from exc_val
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 51, in create
    container = await docker_manager.create_node(request.json.pop("name"),
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/base_manager.py", line 259, in create_node
    await node.create()
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 465, in create
    result = await self.manager.query("POST", f"containers/create?name={self.docker_name}", data=params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 183, in query
    response = await self.http_query(method, path, data=data, params=params)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 227, in http_query
    raise DockerError("Docker timeout " + method + " " + path)
gns3server.compute.docker.docker_error.DockerError: Docker timeout POST containers/create?name=GNS3.NetworkAutomationUpdated-1.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:49:39 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:44:37 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 409 407 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:49:39 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:44:37 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/036ad336-cf1d-434b-96b5-5c4241a361d7 HTTP/1.1" 409 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:49:40 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:49:39 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:49:44 INFO docker_vm.py:1153 Docker container "NetworkAutomationUpdated-3" [21b5f992-7428-4013-9421-85ab79b433ab]: number of Ethernet adapters changed to 1
2026-12-04 20:49:44 INFO docker_vm.py:189 Docker container "NetworkAutomationUpdated-3" [21b5f992-7428-4013-9421-85ab79b433ab]: MAC address changed to 02:42:b5:f9:92:00
2026-12-04 20:49:44 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 20:50:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:50:07 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:51:34 INFO docker_vm.py:1153 Docker container "NetworkAutomationUpdated-4" [09a6a78e-decc-427a-9ebe-e69bf91905f8]: number of Ethernet adapters changed to 1
2026-12-04 20:51:34 INFO docker_vm.py:189 Docker container "NetworkAutomationUpdated-4" [09a6a78e-decc-427a-9ebe-e69bf91905f8]: MAC address changed to 02:42:a6:a7:8e:00
2026-12-04 20:51:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:51:34 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:51:35 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 20:54:14 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 539, in start
    message, payload = await protocol.read()  # type: ignore[union-attr]
                       ^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/streams.py", line 707, in read
    await self._waiter
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 218, in http_query
    response = await self._session.request(method,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 788, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 766, in _connect_and_send_request
    await resp.start(conn)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 534, in start
    with self._timer:
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/helpers.py", line 713, in __exit__
    raise asyncio.TimeoutError from exc_val
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 51, in create
    container = await docker_manager.create_node(request.json.pop("name"),
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/base_manager.py", line 259, in create_node
    await node.create()
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 465, in create
    result = await self.manager.query("POST", f"containers/create?name={self.docker_name}", data=params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 183, in query
    response = await self.http_query(method, path, data=data, params=params)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 227, in http_query
    raise DockerError("Docker timeout " + method + " " + path)
gns3server.compute.docker.docker_error.DockerError: Docker timeout POST containers/create?name=GNS3.NetworkAutomationUpdated-2.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:54:15 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:49:12 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 409 407 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:54:15 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:49:12 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/036ad336-cf1d-434b-96b5-5c4241a361d7 HTTP/1.1" 409 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:54:16 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:54:15 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:54:45 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 539, in start
    message, payload = await protocol.read()  # type: ignore[union-attr]
                       ^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/streams.py", line 707, in read
    await self._waiter
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 218, in http_query
    response = await self._session.request(method,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 788, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 766, in _connect_and_send_request
    await resp.start(conn)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 534, in start
    with self._timer:
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/helpers.py", line 713, in __exit__
    raise asyncio.TimeoutError from exc_val
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 51, in create
    container = await docker_manager.create_node(request.json.pop("name"),
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/base_manager.py", line 259, in create_node
    await node.create()
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 465, in create
    result = await self.manager.query("POST", f"containers/create?name={self.docker_name}", data=params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 183, in query
    response = await self.http_query(method, path, data=data, params=params)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 227, in http_query
    raise DockerError("Docker timeout " + method + " " + path)
gns3server.compute.docker.docker_error.DockerError: Docker timeout POST containers/create?name=GNS3.NetworkAutomationUpdated-3.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:54:45 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:49:44 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 409 407 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:54:46 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:49:44 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/036ad336-cf1d-434b-96b5-5c4241a361d7 HTTP/1.1" 409 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:55:39 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:55:39 +0000] "GET /v2/gns3vm HTTP/1.1" 200 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:55:41 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:55:41 +0000] "GET /v2/iou_license HTTP/1.1" 200 240 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:55:47 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-04 20:55:47 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:55:45 +0000] "GET /v2/gns3vm/engines HTTP/1.1" 200 1317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:55:49 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:55:49 +0000] "GET /v2/gns3vm/engines/vmware/vms HTTP/1.1" 200 203 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:56:35 ERROR route.py:221 Node error detected: DockerError
Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 539, in start
    message, payload = await protocol.read()  # type: ignore[union-attr]
                       ^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/streams.py", line 707, in read
    await self._waiter
asyncio.exceptions.CancelledError

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 218, in http_query
    response = await self._session.request(method,
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 788, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client.py", line 766, in _connect_and_send_request
    await resp.start(conn)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/client_reqrep.py", line 534, in start
    with self._timer:
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/aiohttp/helpers.py", line 713, in __exit__
    raise asyncio.TimeoutError from exc_val
TimeoutError

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/web/route.py", line 200, in control_schema
    await func(request, response)
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/handlers/api/compute/docker_handler.py", line 51, in create
    container = await docker_manager.create_node(request.json.pop("name"),
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/base_manager.py", line 259, in create_node
    await node.create()
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/docker_vm.py", line 465, in create
    result = await self.manager.query("POST", f"containers/create?name={self.docker_name}", data=params)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 183, in query
    response = await self.http_query(method, path, data=data, params=params)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/share/gns3/gns3-server/lib/python3.12/site-packages/gns3server/compute/docker/__init__.py", line 227, in http_query
    raise DockerError("Docker timeout " + method + " " + path)
gns3server.compute.docker.docker_error.DockerError: Docker timeout POST containers/create?name=GNS3.NetworkAutomationUpdated-4.83e9c73d-e612-417e-b361-289025b4b940
2026-12-04 20:56:35 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:51:34 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 409 407 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 20:56:35 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:51:33 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/036ad336-cf1d-434b-96b5-5c4241a361d7 HTTP/1.1" 409 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 20:58:00 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:20:58:00 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:00:56 INFO docker_vm.py:1153 Docker container "NetworkAutomationUpdated-5" [91442824-ca48-4120-85f9-3d12331abc78]: number of Ethernet adapters changed to 1
2026-12-04 21:00:56 INFO docker_vm.py:189 Docker container "NetworkAutomationUpdated-5" [91442824-ca48-4120-85f9-3d12331abc78]: MAC address changed to 02:42:44:28:24:00
2026-12-04 21:00:57 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 21:01:51 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:01:51 +0000] "GET /v2/projects HTTP/1.1" 200 830 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:02:52 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:02:52 +0000] "GET /v2/projects HTTP/1.1" 200 830 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:03:05 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:03:05 +0000] "GET /v2/gns3vm HTTP/1.1" 200 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:03:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:03:07 +0000] "GET /v2/iou_license HTTP/1.1" 200 240 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:03:13 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-04 21:03:13 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:03:10 +0000] "GET /v2/gns3vm/engines HTTP/1.1" 200 1317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:03:14 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:03:14 +0000] "GET /v2/gns3vm/engines/vmware/vms HTTP/1.1" 200 203 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:03:52 ERROR route.py:123 Invalid HTTP authentication for username 'admin'
2026-12-04 21:03:52 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:03:52 +0000] "GET /v2/templates/036ad336-cf1d-434b-96b5-5c4241a361d7 HTTP/1.1" 401 220 "-" "curl/8.5.0"
2026-12-04 21:04:27 INFO docker_vm.py:487 Docker container 'NetworkAutomationUpdated-5' [91442824-ca48-4120-85f9-3d12331abc78] created
2026-12-04 21:04:27 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:00:56 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 201 1013 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:04:27 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:00:56 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/036ad336-cf1d-434b-96b5-5c4241a361d7 HTTP/1.1" 201 2054 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:04:29 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:04:29 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 200 1018 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:04:30 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:04:29 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 200 2128 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:04:30 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:04:30 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:05:00 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:00 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 200 1018 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:05:01 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:00 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 200 2128 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:05:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:07 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ports/udp HTTP/1.1" 201 244 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:05:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:07 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ports/udp HTTP/1.1" 201 244 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:05:07 INFO docker_vm.py:1055 Docker container 'NetworkAutomationUpdated-5' [91442824-ca48-4120-85f9-3d12331abc78]: NIO UDP added to adapter 0
2026-12-04 21:05:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:07 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/91442824-ca48-4120-85f9-3d12331abc78/adapters/0/ports/0/nio HTTP/1.1" 201 381 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:05:07 INFO ethernet_switch.py:275 Ethernet switch "Switch1" [955c736c-2cd4-47df-925b-25d4762250bd]: NIO udp-54153383-5914-485f-80df-55dabaa749fe bound to port 3
2026-12-04 21:05:07 INFO ethernet_switch.py:365 Ethernet switch "Switch1" [955c736c-2cd4-47df-925b-25d4762250bd]: port 3 set as an access port in VLAN 1
2026-12-04 21:05:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:07 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ethernet_switch/nodes/955c736c-2cd4-47df-925b-25d4762250bd/adapters/0/ports/3/nio HTTP/1.1" 201 390 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:05:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:06 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links HTTP/1.1" 201 1292 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:05:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:07 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/c16ed670-f3e8-4198-887b-21118d86fe91 HTTP/1.1" 201 1384 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:05:07 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:07 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/c16ed670-f3e8-4198-887b-21118d86fe91 HTTP/1.1" 201 1464 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:05:13 INFO __init__.py:116 Installing Docker resources in '/home/vagrant/.local/share/GNS3/docker'
2026-12-04 21:05:20 INFO base_node.py:702 Starting new uBridge hypervisor 127.0.0.1:39585
2026-12-04 21:05:21 INFO hypervisor.py:169 starting ubridge: ['/usr/bin/ubridge', '-H', '127.0.0.1:39585']
2026-12-04 21:05:21 INFO hypervisor.py:171 logging to /home/vagrant/GNS3/projects/Sirius_Network/project-files/docker/91442824-ca48-4120-85f9-3d12331abc78/ubridge.log
2026-12-04 21:05:21 INFO hypervisor.py:179 ubridge started PID=7071
2026-12-04 21:05:21 INFO base_node.py:705 Hypervisor 127.0.0.1:39585 has successfully started
2026-12-04 21:05:21 INFO ubridge_hypervisor.py:83 Connected to uBridge hypervisor on 127.0.0.1:39585 after 0.3661 seconds
2026-12-04 21:05:22 INFO docker_vm.py:1013 Created adapter 0 with MAC address 02:42:44:28:24:00 in namespace 6775
2026-12-04 21:05:23 INFO docker_vm.py:586 Docker container 'NetworkAutomationUpdated-5' [adosztal/network_automation:latest] started listen for telnet on 5023
2026-12-04 21:05:23 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:13 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/91442824-ca48-4120-85f9-3d12331abc78/start HTTP/1.1" 204 189 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:05:23 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:05:13 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78/start HTTP/1.1" 200 2134 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:06:18 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:06:17 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:06:25 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:06:25 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 200 1018 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:06:26 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:06:24 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 200 2127 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:06:26 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:06:26 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:06:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:06:31 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/c16ed670-f3e8-4198-887b-21118d86fe91 HTTP/1.1" 201 1465 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:06:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:06:32 +0000] "GET /v2/computes HTTP/1.1" 200 1024 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:06:42 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:06:42 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:10:28 INFO docker_vm.py:1100 Docker VM 'NetworkAutomationUpdated-5' [91442824-ca48-4120-85f9-3d12331abc78]: tap-gns3-e0 removed from adapter 0
2026-12-04 21:10:28 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:27 +0000] "DELETE /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/91442824-ca48-4120-85f9-3d12331abc78/adapters/0/ports/0/nio HTTP/1.1" 204 241 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:10:28 INFO ethernet_switch.py:304 Ethernet switch "Switch1" [955c736c-2cd4-47df-925b-25d4762250bd]: NIO udp-54153383-5914-485f-80df-55dabaa749fe removed from port 3
2026-12-04 21:10:28 INFO nio.py:73 NIO udp-54153383-5914-485f-80df-55dabaa749fe has been deleted
2026-12-04 21:10:28 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:28 +0000] "DELETE /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ethernet_switch/nodes/955c736c-2cd4-47df-925b-25d4762250bd/adapters/0/ports/3/nio HTTP/1.1" 204 250 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:10:28 INFO base_node.py:335 Docker: 'NetworkAutomationUpdated-5' [91442824-ca48-4120-85f9-3d12331abc78]: is closing
2026-12-04 21:10:29 INFO base_node.py:716 Stopping uBridge hypervisor 127.0.0.1:39585
2026-12-04 21:10:29 INFO hypervisor.py:208 Stopping uBridge process PID=7071
2026-12-04 21:10:29 INFO docker_vm.py:624 Docker container 'NetworkAutomationUpdated-5' fix ownership, state = running
2026-12-04 21:10:41 INFO docker_vm.py:876 Docker container 'NetworkAutomationUpdated-5' [adosztal/network_automation:latest] stopped
2026-12-04 21:10:57 INFO docker_vm.py:949 Docker container 'NetworkAutomationUpdated-5' [adosztal/network_automation:latest] removed
2026-12-04 21:11:31 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:28 +0000] "DELETE /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 204 183 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:11:31 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:27 +0000] "DELETE /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 204 168 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:31 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:37 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:31 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:41 +0000] "DELETE /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:31 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:41 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:45 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:10:46 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:32 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:32 +0000] "DELETE /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:32 +0000] "GET /v2/gns3vm HTTP/1.1" 200 378 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:32 +0000] "GET /v2/iou_license HTTP/1.1" 200 240 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:32 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:32 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:33 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:32 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/91442824-ca48-4120-85f9-3d12331abc78 HTTP/1.1" 404 317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:34 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-04 21:11:35 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:33 +0000] "GET /v2/gns3vm/engines HTTP/1.1" 200 1317 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:35 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:35 +0000] "GET /v2/gns3vm/engines/vmware/vms HTTP/1.1" 200 203 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:11:57 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:56 +0000] "GET /v2/compute/docker/images HTTP/1.1" 200 393 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:11:57 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:11:56 +0000] "GET /v2/computes/local/docker/images HTTP/1.1" 200 411 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:13:56 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:13:56 +0000] "DELETE /v2/templates/036ad336-cf1d-434b-96b5-5c4241a361d7 HTTP/1.1" 204 154 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:13:56 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:13:56 +0000] "POST /v2/templates HTTP/1.1" 201 891 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:14:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:14:34 +0000] "PUT /v2/templates/74ff7499-3c43-4e95-adb1-2ad3bcb2b751 HTTP/1.1" 200 891 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:14:41 INFO docker_vm.py:1153 Docker container "NetworkAutomationTool-1" [45aef488-69ce-4e1e-b16c-a63533946c4c]: number of Ethernet adapters changed to 1
2026-12-04 21:14:41 INFO docker_vm.py:189 Docker container "NetworkAutomationTool-1" [45aef488-69ce-4e1e-b16c-a63533946c4c]: MAC address changed to 02:42:ae:f4:88:00
2026-12-04 21:14:42 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 21:14:44 INFO docker_vm.py:487 Docker container 'NetworkAutomationTool-1' [45aef488-69ce-4e1e-b16c-a63533946c4c] created
2026-12-04 21:14:44 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:14:41 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes HTTP/1.1" 201 1017 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:14:44 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:14:41 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/templates/74ff7499-3c43-4e95-adb1-2ad3bcb2b751 HTTP/1.1" 201 2055 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:14:45 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:14:45 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 1022 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:14:45 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:14:45 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 2129 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:01 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:01 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ports/udp HTTP/1.1" 201 244 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:01 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:01 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ports/udp HTTP/1.1" 201 244 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:01 INFO docker_vm.py:1055 Docker container 'NetworkAutomationTool-1' [45aef488-69ce-4e1e-b16c-a63533946c4c]: NIO UDP added to adapter 0
2026-12-04 21:15:01 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:01 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c/adapters/0/ports/0/nio HTTP/1.1" 201 381 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:01 INFO ethernet_switch.py:275 Ethernet switch "Switch1" [955c736c-2cd4-47df-925b-25d4762250bd]: NIO udp-76aade11-3744-4e6e-bd7e-bf4bd65ca660 bound to port 3
2026-12-04 21:15:01 INFO ethernet_switch.py:365 Ethernet switch "Switch1" [955c736c-2cd4-47df-925b-25d4762250bd]: port 3 set as an access port in VLAN 1
2026-12-04 21:15:01 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:01 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/ethernet_switch/nodes/955c736c-2cd4-47df-925b-25d4762250bd/adapters/0/ports/3/nio HTTP/1.1" 201 390 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:01 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:01 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links HTTP/1.1" 201 1292 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:02 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:01 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/acc15712-4fb0-4389-a4ce-3c271fb1a2d0 HTTP/1.1" 201 1384 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:02 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:02 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/acc15712-4fb0-4389-a4ce-3c271fb1a2d0 HTTP/1.1" 201 1464 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:11 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:11 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 1022 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:11 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:11 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 2128 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:12 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:12 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:22 INFO base_node.py:208 Docker: NetworkAutomationTool-1 [45aef488-69ce-4e1e-b16c-a63533946c4c] renamed to NetworkAutomationTool
2026-12-04 21:15:22 INFO docker_vm.py:949 Docker container 'NetworkAutomationTool' [breizhlandocker/network_automation:latest] removed
2026-12-04 21:15:22 INFO docker_vm.py:293 Mount resources from "/home/vagrant/.local/share/GNS3/docker"
2026-12-04 21:15:23 INFO docker_vm.py:487 Docker container 'NetworkAutomationTool' [45aef488-69ce-4e1e-b16c-a63533946c4c] created
2026-12-04 21:15:23 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:22 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 1016 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:23 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:22 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 2121 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:23 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:23 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 1016 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:23 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:23 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 2121 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:33 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:33 +0000] "PUT /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 1016 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:33 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:33 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c HTTP/1.1" 200 2120 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:34 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:34 +0000] "GET /v2/computes HTTP/1.1" 200 1022 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:41 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:41 +0000] "PUT /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/links/acc15712-4fb0-4389-a4ce-3c271fb1a2d0 HTTP/1.1" 201 1465 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:15:43 INFO __init__.py:116 Installing Docker resources in '/home/vagrant/.local/share/GNS3/docker'
2026-12-04 21:15:46 INFO base_node.py:702 Starting new uBridge hypervisor 127.0.0.1:33693
2026-12-04 21:15:47 INFO hypervisor.py:169 starting ubridge: ['/usr/bin/ubridge', '-H', '127.0.0.1:33693']
2026-12-04 21:15:47 INFO hypervisor.py:171 logging to /home/vagrant/GNS3/projects/Sirius_Network/project-files/docker/45aef488-69ce-4e1e-b16c-a63533946c4c/ubridge.log
2026-12-04 21:15:47 INFO hypervisor.py:179 ubridge started PID=7699
2026-12-04 21:15:47 INFO base_node.py:705 Hypervisor 127.0.0.1:33693 has successfully started
2026-12-04 21:15:47 INFO ubridge_hypervisor.py:83 Connected to uBridge hypervisor on 127.0.0.1:33693 after 0.1170 seconds
2026-12-04 21:15:47 INFO docker_vm.py:1013 Created adapter 0 with MAC address 02:42:ae:f4:88:00 in namespace 7399
2026-12-04 21:15:48 INFO docker_vm.py:586 Docker container 'NetworkAutomationTool' [breizhlandocker/network_automation:latest] started listen for telnet on 5023
2026-12-04 21:15:48 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:43 +0000] "POST /v2/compute/projects/83e9c73d-e612-417e-b361-289025b4b940/docker/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c/start HTTP/1.1" 204 189 "-" "Python/3.12 aiohttp/3.13.5"
2026-12-04 21:15:48 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:15:43 +0000] "POST /v2/projects/83e9c73d-e612-417e-b361-289025b4b940/nodes/45aef488-69ce-4e1e-b16c-a63533946c4c/start HTTP/1.1" 200 2126 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:20:55 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:20:54 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:29:22 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:29:22 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:30:29 INFO router.py:1605 saving startup-config to /home/vagrant/GNS3/projects/Sirius_Network/project-files/dynamips/db399ebf-b225-4110-b828-1a6697991d84/configs/i1_startup-config.cfg
2026-12-04 21:30:29 INFO router.py:1616 saving private-config to /home/vagrant/GNS3/projects/Sirius_Network/project-files/dynamips/db399ebf-b225-4110-b828-1a6697991d84/configs/i1_private-config.cfg
2026-12-04 21:40:12 INFO web_log.py:232 127.0.0.1 [04/Dec/2026:21:40:12 +0000] "GET /v2/computes HTTP/1.1" 200 1023 "-" "GNS3 QT Client v2.2.61"
2026-12-04 21:50:29 INFO router.py:1605 saving startup-config to /home/vagrant/GNS3/projects/Sirius_Network/project-files/dynamips/db399ebf-b225-4110-b828-1a6697991d84/configs/i1_startup-config.cfg
2026-12-04 21:50:30 INFO router.py:1616 saving private-config to /home/vagrant/GNS3/projects/Sirius_Network/project-files/dynamips/d