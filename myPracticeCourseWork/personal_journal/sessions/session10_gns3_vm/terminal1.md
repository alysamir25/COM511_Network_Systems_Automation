vagrant@vagrant:~/Desktop$ sudo systemctl status docker
● docker.service - Docker Application Container Engine
     Loaded: loaded (/usr/lib/systemd/system/docker.service; e>
     Active: active (running) since Thu 2026-12-03 09:34:05 UT>
TriggeredBy: ● docker.socket
       Docs: https://docs.docker.com
   Main PID: 3948 (dockerd)
      Tasks: 8
     Memory: 32.3M (peak: 33.5M)
        CPU: 18.647s
     CGroup: /system.slice/docker.service
             └─3948 /usr/bin/dockerd -H fd:// --containerd=/ru>

Dec 03 09:33:36 vagrant dockerd[3948]: time="2026-12-03T09:33:>
Dec 03 09:33:37 vagrant dockerd[3948]: time="2026-12-03T09:33:>
Dec 03 09:33:37 vagrant dockerd[3948]: time="2026-12-03T09:33:>
Dec 03 09:34:01 vagrant dockerd[3948]: time="2026-12-03T09:34:>
Dec 03 09:34:02 vagrant dockerd[3948]: time="2026-12-03T09:34:>
Dec 03 09:34:02 vagrant dockerd[3948]: time="2026-12-03T09:34:>
Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:>
Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:>
Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:>
Dec 03 09:34:05 vagrant systemd[1]: Started docker.service - D>
lines 5-22/22 (END)
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
                                                                                                                                                                                                                  
       Docs: https://docs.docker.com
   Main PID: 3948 (dockerd)
      Tasks: 8
     Memory: 32.3M (peak: 33.5M)
        CPU: 18.647s
     CGroup: /system.slice/docker.service
             └─3948 /usr/bin/dockerd -H fd:// --containerd=/run/containerd/containerd.sock

Dec 03 09:33:36 vagrant dockerd[3948]: time="2026-12-03T09:33:36.600524025Z" level=info msg="Restoring containers: start."
Dec 03 09:33:37 vagrant dockerd[3948]: time="2026-12-03T09:33:37.404249453Z" level=info msg="Deleting nftables IPv4 rules" error="running nft: /dev/stdin:1:17-30: Error: Could not process rule: No such file or>
Dec 03 09:33:37 vagrant dockerd[3948]: time="2026-12-03T09:33:37.615812864Z" level=info msg="Deleting nftables IPv6 rules" error="running nft: /dev/stdin:1:18-31: Error: Could not process rule: No such file or>
Dec 03 09:34:01 vagrant dockerd[3948]: time="2026-12-03T09:34:01.727063693Z" level=info msg="Loading containers: done."
Dec 03 09:34:02 vagrant dockerd[3948]: time="2026-12-03T09:34:02.210710829Z" level=info msg="Docker daemon" commit=54cd494 containerd-snapshotter=true storage-driver=overlayfs version=29.10.1
Dec 03 09:34:02 vagrant dockerd[3948]: time="2026-12-03T09:34:02.218910160Z" level=info msg="Initializing buildkit"
Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:05.374938973Z" level=info msg="Completed buildkit initialization"
Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:05.528296668Z" level=info msg="Daemon has completed initialization"
Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:05.529671262Z" level=info msg="API listen on /run/docker.sock"
Dec 03 09:34:05 vagrant systemd[1]: Started docker.service - Docker Application Container Engine.
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
~
vagrant@vagrant:~/Desktop$ 
vagrant@vagrant:~/Desktop$ docker --version
Docker version 29.10.1, build c48360f
vagrant@vagrant:~/Desktop$ sudo docker info
Client: Docker Engine - Community
 Version:    29.10.1
 Context:    default
 Debug Mode: false
 Plugins:
  buildx: Docker Buildx (Docker Inc.)
    Version:  v0.39.1
    Path:     /usr/libexec/docker/cli-plugins/docker-buildx
  compose: Docker Compose (Docker Inc.)
    Version:  v5.8.1
    Path:     /usr/libexec/docker/cli-plugins/docker-compose

Server:
 Containers: 0
  Running: 0
  Paused: 0
  Stopped: 0
 Images: 2
 Server Version: 29.10.1
 Storage Driver: overlayfs
  driver-type: io.containerd.snapshotter.v1
 Logging Driver: json-file
 Cgroup Driver: systemd
 Cgroup Version: 2
 Plugins:
  Volume: local
  Network: bridge host ipvlan macvlan null overlay
  Log: awslogs fluentd gcplogs gelf journald json-file local splunk syslog
 CDI spec directories:
  /etc/cdi
  /var/run/cdi
 Swarm: inactive
 Runtimes: io.containerd.runc.v2 runc
 Default Runtime: runc
 Init Binary: docker-init
 containerd version: b7a25261e029d68978bbf290df0a62fc819b3c51
 runc version: v1.5.3-0-g46365c62
 init version: de40ad0
 Security Options:
  apparmor
   Profile: default
  seccomp
   Profile: builtin
  cgroupns
 Kernel Version: 6.8.0-86-generic
 Operating System: Ubuntu 24.04.5 LTS
 OSType: linux
 Architecture: x86_64
 CPUs: 1
 Total Memory: 3.823GiB
 Name: vagrant
 ID: 0c6a3d95-ffb9-4fc7-9c9a-cca156447cac
 Docker Root Dir: /var/lib/docker
 Debug Mode: false
 Experimental: false
 Insecure Registries:
  127.0.0.0/8
  ::1/128
 Live Restore Enabled: false
 Firewall Backend: iptables
  EnableUserlandProxy: true
  UserlandProxyPath: /usr/bin/docker-proxy

vagrant@vagrant:~/Desktop$ sudo docker ps -a
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
vagrant@vagrant:~/Desktop$ sudo docker images
                                                                                                                                                                                              i Info →   U  In Use
IMAGE                                ID             DISK USAGE   CONTENT SIZE   EXTRA
adosztal/network_automation:latest   ebd79da9ff5c        995MB          232MB        
gns3/ubuntu:resolute                 e99a199b0669        266MB         67.6MB        
vagrant@vagrant:~/Desktop$ vagrant@vagrant:~/Desktop$ sudo systemctl status docker
bash: vagrant@vagrant:~/Desktop$: No such file or directory
vagrant@vagrant:~/Desktop$ ● docker.service - Docker Application Container Engine
                                   
                                                                             bash: ●: command not found
vagrant@vagrant:~/Desktop$      Loaded: loaded (/usr/lib/systemd/system/docker.service; e>
bash: syntax error near unexpected token `('
vagrant@vagrant:~/Desktop$      Active: active (running) since Thu 2026-12-03 09:34:05 UT>
bash: syntax error near unexpected token `('
vagrant@vagrant:~/Desktop$ TriggeredBy: ● docker.socket
                                                                                                                                     
                         bash: TriggeredBy:: command not found
vagrant@vagrant:~/Desktop$        Docs: https://docs.docker.com
                                     bash: Docs:: command not found
vagrant@vagrant:~/Desktop$    Main PID: 3948 (dockerd)
bash: syntax error near unexpected token `('
vagrant@vagrant:~/Desktop$       Tasks: 8
                                           bash: Tasks:: command not found
vagrant@vagrant:~/Desktop$      Memory: 32.3M (peak: 33.5M)
bash: syntax error near unexpected token `('
vagrant@vagrant:~/Desktop$         CPU: 18.647s
                                           bash: CPU:: command not found
vagrant@vagrant:~/Desktop$      CGroup: /system.slice/docker.service
                                          bash: CGroup:: command not found
vagrant@vagrant:~/Desktop$              └─3948 /usr/bin/dockerd -H fd:// --containerd=/ru>
bash: syntax error near unexpected token `newline'
vagrant@vagrant:~/Desktop$ 
vagrant@vagrant:~/Desktop$ Dec 03 09:33:36 vagrant dockerd[3948]: time="2026-12-03T09:33:>
> Dec 03 09:33:37 vagrant dockerd[3948]: time="2026-12-03T09:33:>
bash: syntax error near unexpected token `newline'
vagrant@vagrant:~/Desktop$ Dec 03 09:33:37 vagrant dockerd[3948]: time="2026-12-03T09:33:>
> Dec 03 09:34:01 vagrant dockerd[3948]: time="2026-12-03T09:34:>
bash: syntax error near unexpected token `newline'
vagrant@vagrant:~/Desktop$ Dec 03 09:34:02 vagrant dockerd[3948]: time="2026-12-03T09:34:>
> Dec 03 09:34:02 vagrant dockerd[3948]: time="2026-12-03T09:34:>
bash: syntax error near unexpected token `newline'
vagrant@vagrant:~/Desktop$ Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:>
> Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:>
bash: syntax error near unexpected token `newline'
vagrant@vagrant:~/Desktop$ Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:>
> Dec 03 09:34:05 vagrant systemd[1]: Started docker.service - D>
> lines 5-22/22 (END)
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>                                                                                                                                                                                                                   
>        Docs: https://docs.docker.com
>    Main PID: 3948 (dockerd)
>       Tasks: 8
>      Memory: 32.3M (peak: 33.5M)
>         CPU: 18.647s
>      CGroup: /system.slice/docker.service
>              └─3948 /usr/bin/dockerd -H fd:// --containerd=/run/containerd/containerd.sock
> 
> Dec 03 09:33:36 vagrant dockerd[3948]: time="2026-12-03T09:33:36.600524025Z" level=info msg="Restoring containers: start."
> Dec 03 09:33:37 vagrant dockerd[3948]: time="2026-12-03T09:33:37.404249453Z" level=info msg="Deleting nftables IPv4 rules" error="running nft: /dev/stdin:1:17-30: Error: Could not process rule: No such file or>
bash: syntax error near unexpected token `newline'
vagrant@vagrant:~/Desktop$ Dec 03 09:33:37 vagrant dockerd[3948]: time="2026-12-03T09:33:37.615812864Z" level=info msg="Deleting nftables IPv6 rules" error="running nft: /dev/stdin:1:18-31: Error: Could not process rule: No such file or>
> Dec 03 09:34:01 vagrant dockerd[3948]: time="2026-12-03T09:34:01.727063693Z" level=info msg="Loading containers: done."
> Dec 03 09:34:02 vagrant dockerd[3948]: time="2026-12-03T09:34:02.210710829Z" level=info msg="Docker daemon" commit=54cd494 containerd-snapshotter=true storage-driver=overlayfs version=29.10.1
> Dec 03 09:34:02 vagrant dockerd[3948]: time="2026-12-03T09:34:02.218910160Z" level=info msg="Initializing buildkit"
> Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:05.374938973Z" level=info msg="Completed buildkit initialization"
> Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:05.528296668Z" level=info msg="Daemon has completed initialization"
> Dec 03 09:34:05 vagrant dockerd[3948]: time="2026-12-03T09:34:05.529671262Z" level=info msg="API listen on /run/docker.sock"
> Dec 03 09:34:05 vagrant systemd[1]: Started docker.service - Docker Application Container Engine.
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> ~
> vagrant@vagrant:~/Desktop$ 
> vagrant@vagrant:~/Desktop$ docker --version
> Docker version 29.10.1, build c48360f
> vagrant@vagrant:~/Desktop$ sudo docker info
> Client: Docker Engine - Community
>  Version:    29.10.1
>  Context:    default
>  Debug Mode: false
>  Plugins:
>   buildx: Docker Buildx (Docker Inc.)
>     Version:  v0.39.1
>     Path:     /usr/libexec/docker/cli-plugins/docker-buildx
>   compose: Docker Compose (Docker Inc.)
>     Version:  v5.8.1
>     Path:     /usr/libexec/docker/cli-plugins/docker-compose
> 
> Server:
>  Containers: 0
>   Running: 0
>   Paused: 0
>   Stopped: 0
>  Images: 2
>  Server Version: 29.10.1
>  Storage Driver: overlayfs
>   driver-type: io.containerd.snapshotter.v1
>  Logging Driver: json-file
>  Cgroup Driver: systemd
>  Cgroup Version: 2
>  Plugins:
>   Volume: local
>   Network: bridge host ipvlan macvlan null overlay
>   Log: awslogs fluentd gcplogs gelf journald json-file local splunk syslog
>  CDI spec directories:
>   /etc/cdi
>   /var/run/cdi
>  Swarm: inactive
>  Runtimes: io.containerd.runc.v2 runc
>  Default Runtime: runc
>  Init Binary: docker-init
>  containerd version: b7a25261e029d68978bbf290df0a62fc819b3c51
>  runc version: v1.5.3-0-g46365c62
>  init version: de40ad0
>  Security Options:
>   apparmor
>    Profile: default
>   seccomp
>    Profile: builtin
>   cgroupns
>  Kernel Version: 6.8.0-86-generic
>  Operating System: Ubuntu 24.04.5 LTS
>  OSType: linux
>  Architecture: x86_64
>  CPUs: 1
>  Total Memory: 3.823GiB
>  Name: vagrant
>  ID: 0c6a3d95-ffb9-4fc7-9c9a-cca156447cac
>  Docker Root Dir: /var/lib/docker
>  Debug Mode: false
>  Experimental: false
>  Insecure Registries:
>   127.0.0.0/8
>   ::1/128
>  Live Restore Enabled: false
>  Firewall Backend: iptables
>   EnableUserlandProxy: true
>   UserlandProxyPath: /usr/bin/docker-proxy
> 
> vagrant@vagrant:~/Desktop$ sudo docker ps -a
> CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS   
> vagrant@vagrant:~/Desktop$ sudo docker images
>                                                                
> IMAGE                                ID             DISK USAGE 
> adosztal/network_automation:latest   ebd79da9ff5c        995MB 
> gns3/ubuntu:resolute                 e99a199b0669        266MB 
> vagrant@vagrant:~/Desktop$ 
> ^C
vagrant@vagrant:~/Desktop$ docker info
Client: Docker Engine - Community
 Version:    29.10.1
 Context:    default
 Debug Mode: false
 Plugins:
  buildx: Docker Buildx (Docker Inc.)
    Version:  v0.39.1
    Path:     /usr/libexec/docker/cli-plugins/docker-buildx
  compose: Docker Compose (Docker Inc.)
    Version:  v5.8.1
    Path:     /usr/libexec/docker/cli-plugins/docker-compose

Server:
 Containers: 0
  Running: 0
  Paused: 0
  Stopped: 0
 Images: 2
 Server Version: 29.10.1
 Storage Driver: overlayfs
  driver-type: io.containerd.snapshotter.v1
 Logging Driver: json-file
 Cgroup Driver: systemd
 Cgroup Version: 2
 Plugins:
  Volume: local
  Network: bridge host ipvlan macvlan null overlay
  Log: awslogs fluentd gcplogs gelf journald json-file local splunk syslog
 CDI spec directories:
  /etc/cdi
  /var/run/cdi
 Swarm: inactive
 Runtimes: io.containerd.runc.v2 runc
 Default Runtime: runc
 Init Binary: docker-init
 containerd version: b7a25261e029d68978bbf290df0a62fc819b3c51
 runc version: v1.5.3-0-g46365c62
 init version: de40ad0
 Security Options:
  apparmor
   Profile: default
  seccomp
   Profile: builtin
  cgroupns
 Kernel Version: 6.8.0-86-generic
 Operating System: Ubuntu 24.04.5 LTS
 OSType: linux
 Architecture: x86_64
 CPUs: 1
 Total Memory: 3.823GiB
 Name: vagrant
 ID: 0c6a3d95-ffb9-4fc7-9c9a-cca156447cac
 Docker Root Dir: /var/lib/docker
 Debug Mode: false
 Experimental: false
 Insecure Registries:
  127.0.0.0/8
  ::1/128
 Live Restore Enabled: false
 Firewall Backend: iptables
  EnableUserlandProxy: true
  UserlandProxyPath: /usr/bin/docker-proxy

vagrant@vagrant:~/Desktop$ docker ps -a --no-trunc
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
vagrant@vagrant:~/Desktop$ echo "=== GNS3 server process ==="
pgrep -af gns3server

echo "=== GNS3 server log files ==="
find ~/.config/GNS3 -type f -name '*server*.log' -print

echo "=== Latest server log ==="
LOG=$(find ~/.config/GNS3 -type f -name '*server*.log' -print -quit)
if [ -n "$LOG" ]; then
    tail -n 100 "$LOG"
else
    echo "No GNS3 server log found"
fi
=== GNS3 server process ===
4283 /usr/share/gns3/gns3-server/bin/python /usr/bin/gns3server --daemon
=== GNS3 server log files ===
/home/vagrant/.config/GNS3/2.2/gns3_server.log
=== Latest server log ===
2026-12-03 09:37:40 INFO run.py:218 GNS3 server version 2.2.61
2026-12-03 09:37:40 INFO run.py:220 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-03 09:37:40 INFO run.py:223 Config file /home/vagrant/.config/GNS3/2.2/gns3_server.conf loaded
2026-12-03 09:37:40 WARNING run.py:229 Local mode is enabled. Beware, clients will have full control on your filesystem
2026-12-03 09:37:40 INFO run.py:236 HTTP authentication is enabled with username 'admin'
2026-12-03 09:37:40 INFO run.py:242 Running with Python 3.12.3 and has PID 4208
2026-12-03 09:37:40 INFO run.py:248 Using system certificate store for SSL connections
2026-12-03 09:37:40 INFO run.py:78 Current locale is en_US.UTF-8
2026-12-03 09:37:41 INFO web_server.py:349 Starting server on localhost:3080
2026-12-03 09:37:41 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-03 09:37:41 INFO __init__.py:74 Controller is starting
2026-12-03 09:37:41 INFO __init__.py:329 Installing base configs in '/home/vagrant/GNS3/configs'
2026-12-03 09:37:41 INFO __init__.py:342 Installing built-in disks in '/home/vagrant/GNS3/images/QEMU'
2026-12-03 09:37:41 INFO __init__.py:255 Comparing controller version 2.2.61 with config version 2.2.61
2026-12-03 09:37:41 INFO __init__.py:263 Built-in appliances are installed in '/home/vagrant/.local/share/GNS3/appliances'
2026-12-03 09:37:45 INFO compute.py:69 Create compute local
2026-12-03 09:37:45 INFO compute.py:369 Connecting to compute 'local'
2026-12-03 09:37:45 WARNING compute.py:372 Cannot connect to compute 'local': Cannot connect to host localhost:3080 ssl:default [Connect call failed ('127.0.0.1', 3080)]
2026-12-03 09:37:45 INFO web_server.py:247 Computing image checksums...
2026-12-03 09:37:46 INFO web_server.py:249 Finished computing image checksums
2026-12-03 09:37:50 INFO compute.py:369 Connecting to compute 'local'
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
vagrant@vagrant:~/Desktop$ sudo ss -ltnp | grep ':3080'
LISTEN 0      100        127.0.0.1:3080      0.0.0.0:*    users:(("gns3server",pid=4283,fd=4))                  
vagrant@vagrant:~/Desktop$ echo "===== RUNNING GNS3 PROCESS ====="
ps -ww -p 4283 -o pid,ppid,user,args                                                                                                  
                                                                                                                                      
echo "===== ACTUAL PROCESS ARGUMENTS ====="                                                                                                    
tr '\0' ' ' < /proc/4283/cmdline                                                                                                                    
echo                                                                                                                                                        
                                                                                                                                                            
echo "===== SERVER CONFIGURATION ====="                                                                                                                     
grep -nE '^\[Server\]|^[[:space:]]*(local|projects_path|protect_path_traversal|host|port)[[:space:]]*=' \                                                   
~/.config/GNS3/2.2/gns3_server.conf                                                                                                                          
                                                                                                                                                                 
echo "===== LATEST SERVER LOG ====="                                                                                                                               
tail -n 30 ~/.config/GNS3/2.2/gns3_server.log                                                                                                                      
===== RUNNING GNS3 PROCESS =====
    PID    PPID USER     COMMAND
   4283    2234 vagrant  /usr/share/gns3/gns3-server/bin/python /usr/bin/gns3server --daemon
===== ACTUAL PROCESS ARGUMENTS =====
/usr/share/gns3/gns3-server/bin/python /usr/bin/gns3server --daemon 
===== SERVER CONFIGURATION =====
1:[Server]
4:host = localhost
5:port = 3080
7:projects_path = /home/vagrant/GNS3/projects
===== LATEST SERVER LOG =====
2026-12-03 09:37:40 INFO run.py:220 Copyright (c) 2007-2026 GNS3 Technologies Inc.
2026-12-03 09:37:40 INFO run.py:223 Config file /home/vagrant/.config/GNS3/2.2/gns3_server.conf loaded
2026-12-03 09:37:40 WARNING run.py:229 Local mode is enabled. Beware, clients will have full control on your filesystem
2026-12-03 09:37:40 INFO run.py:236 HTTP authentication is enabled with username 'admin'
2026-12-03 09:37:40 INFO run.py:242 Running with Python 3.12.3 and has PID 4208
2026-12-03 09:37:40 INFO run.py:248 Using system certificate store for SSL connections
2026-12-03 09:37:40 INFO run.py:78 Current locale is en_US.UTF-8
2026-12-03 09:37:41 INFO web_server.py:349 Starting server on localhost:3080
2026-12-03 09:37:41 INFO __init__.py:70 Load controller configuration file /home/vagrant/.config/GNS3/2.2/gns3_controller.conf
2026-12-03 09:37:41 INFO __init__.py:74 Controller is starting
2026-12-03 09:37:41 INFO __init__.py:329 Installing base configs in '/home/vagrant/GNS3/configs'
2026-12-03 09:37:41 INFO __init__.py:342 Installing built-in disks in '/home/vagrant/GNS3/images/QEMU'
2026-12-03 09:37:41 INFO __init__.py:255 Comparing controller version 2.2.61 with config version 2.2.61
2026-12-03 09:37:41 INFO __init__.py:263 Built-in appliances are installed in '/home/vagrant/.local/share/GNS3/appliances'
2026-12-03 09:37:45 INFO compute.py:69 Create compute local
2026-12-03 09:37:45 INFO compute.py:369 Connecting to compute 'local'
2026-12-03 09:37:45 WARNING compute.py:372 Cannot connect to compute 'local': Cannot connect to host localhost:3080 ssl:default [Connect call failed ('127.0.0.1', 3080)]
2026-12-03 09:37:45 INFO web_server.py:247 Computing image checksums...
2026-12-03 09:37:46 INFO web_server.py:249 Finished computing image checksums
2026-12-03 09:37:50 INFO compute.py:369 Connecting to compute 'local'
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
vagrant@vagrant:~/Desktop$ kill -SIGINT 4283 2>/dev/null
sleep 2
pgrep -af gns3server
4283 /usr/share/gns3/gns3-server/bin/python /usr/bin/gns3server --daemon
vagrant@vagrant:~/Desktop$ echo "===== SERVER PROCESS ====="
ps -o pid,ppid,stat,etime,args -p 4283

echo "===== PARENT PROCESS ====="
ps -fp 2234

echo "===== GNS3 SERVICE ====="
sudo systemctl status gns3 --no-pager
===== SERVER PROCESS =====
    PID    PPID STAT     ELAPSED COMMAND
===== PARENT PROCESS =====
UID          PID    PPID  C STIME TTY          TIME CMD
vagrant     2234    2216  0 Dec02 ?        00:00:05 lxqt-session
===== GNS3 SERVICE =====
○ gns3.service - GNS3 server
     Loaded: loaded (/usr/lib/systemd/system/gns3.service; enabled; preset: enabled)
     Active: inactive (dead) since Thu 2026-12-03 09:43:09 UTC; 1h 7min ago
   Duration: 3min 37.711s
    Process: 4224 ExecStartPre=/bin/mkdir -p /var/log/gns3 /run/gns3 (code=exited, status=0/SUCCESS)
    Process: 4226 ExecStartPre=/bin/chown -R gns3:gns3 /var/log/gns3 /run/gns3 (code=exited, status=0/SUCCESS)
    Process: 4228 ExecStart=/usr/bin/gns3server --log /var/log/gns3/gns3.log --pid /run/gns3/gns3.pid --daemon (code=exited, status=0/SUCCESS)
   Main PID: 4230 (code=exited, status=0/SUCCESS)
        CPU: 8.950s

Dec 03 09:39:25 vagrant systemd[1]: Starting gns3.service - GNS3 server...
Dec 03 09:39:26 vagrant systemd[1]: gns3.service: Can't open PID file /run/gns3/gns3.pid (yet?) after start: No such file or directory
Dec 03 09:39:29 vagrant gns3server[4230]: No configuration file could be found or read
Dec 03 09:39:29 vagrant systemd[1]: Started gns3.service - GNS3 server.
Dec 03 09:43:06 vagrant systemd[1]: Stopping gns3.service - GNS3 server...
Dec 03 09:43:09 vagrant systemd[1]: gns3.service: Deactivated successfully.
Dec 03 09:43:09 vagrant systemd[1]: Stopped gns3.service - GNS3 server.
Dec 03 09:43:09 vagrant systemd[1]: gns3.service: Consumed 8.950s CPU time.
vagrant@vagrant:~/Desktop$ 
