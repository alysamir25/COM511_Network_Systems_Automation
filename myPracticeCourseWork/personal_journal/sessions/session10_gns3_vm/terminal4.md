```
vagrant@vagrant:~/Desktop$ docker system df



      


^Cvagrant@vagrant:~/Desktop$ docker system df
^Cvagrant@vagrant:~/Desktop$ sudo journalctl -u docker --since "30 minutes ago" --no-pager | tail -n 80
Dec 04 20:23:22 vagrant dockerd[3948]: time="2026-12-04T20:23:22.186330618Z" level=info msg="request cancelled by client" error="context canceled" method=GET module=api request-url=/v1.57/system/df status=499 vars="map[version:1.57]"
Dec 04 20:23:22 vagrant dockerd[3948]: time="2026-12-04T20:23:22.210402918Z" level=warning msg="Failed to determine size of volume" error="context canceled" volume=01dd3eb6c5205d8374929aa71b8694b5e9daa44cfe603d735e7df9190a33a13f
Dec 04 20:26:17 vagrant dockerd[3948]: time="2026-12-04T20:26:17.894087802Z" level=info msg="request cancelled by client" error="context canceled" method=GET module=api request-url=/v1.57/system/df status=499 vars="map[version:1.57]"
Dec 04 20:26:17 vagrant dockerd[3948]: time="2026-12-04T20:26:17.902049806Z" level=warning msg="Failed to determine size of volume" error="context canceled" volume=9eafb754ba40e0a5d6929876dd21304c0e4966a8955bf65b230bfbd6bf8c3208
Dec 04 20:26:57 vagrant dockerd[3948]: time="2026-12-04T20:26:57.879806801Z" level=info msg="request cancelled by client" error="context canceled" method=GET module=api request-url=/v1.57/system/df status=499 vars="map[version:1.57]"
Dec 04 20:26:57 vagrant dockerd[3948]: time="2026-12-04T20:26:57.901165353Z" level=warning msg="Failed to determine size of volume" error="context canceled" volume=01dd3eb6c5205d8374929aa71b8694b5e9daa44cfe603d735e7df9190a33a13f
vagrant@vagrant:~/Desktop$ docker image inspect adosztal/network_automation:latest
[
    {
        "Id": "sha256:ebd79da9ff5ced04e0d673d1a2fdc187e2caefe1c50fa3b1fa9d1ea76a7ea951",
        "RepoTags": [
            "adosztal/network_automation:latest"
        ],
        "RepoDigests": [
            "adosztal/network_automation@sha256:ebd79da9ff5ced04e0d673d1a2fdc187e2caefe1c50fa3b1fa9d1ea76a7ea951"
        ],
        "Created": "2021-04-08T06:23:13.999698569Z",
        "Config": {
            "Env": [
                "PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
            ],
            "Cmd": [
                "sh",
                "-c",
                "cd; exec bash -i"
            ],
            "Volumes": {
                "/etc": {},
                "/root": {},
                "/usr": {}
            }
        },
        "Architecture": "amd64",
        "Os": "linux",
        "Size": 994941329,
        "RootFS": {
            "Type": "layers",
            "Layers": [
                "sha256:0e64bafdc7ee828d0f3995bebfa388ced52a625ad2969eeb569f4a83db56d505",
                "sha256:935f303ebf75656fcbf822491f56646c5a875bd0ad0bf2529671d31dd5456dfa",
                "sha256:346be19f13b0ccad355ab89265edaa4ac5958a42b8bb0492d2d22d9e4538def4",
                "sha256:d15e37c84aae3aa014a3ed2ff77957a9bb817c0e3317e5c69c44d0095328263d",
                "sha256:a156a5499f460c402d1bbd10b51d25cf24bd6ab835b1a5e79de54b8cad6d4372"
            ]
        },
        "Metadata": {
            "LastTagTime": "2026-12-02T12:30:13.327440383Z"
        },
        "Descriptor": {
            "mediaType": "application/vnd.docker.distribution.manifest.v2+json",
            "digest": "sha256:ebd79da9ff5ced04e0d673d1a2fdc187e2caefe1c50fa3b1fa9d1ea76a7ea951",
            "size": 1363
        },
        "Identity": {
            "Pull": [
                {
                    "Repository": "docker.io/adosztal/network_automation"
                }
            ]
        }
    }
]
vagrant@vagrant:~/Desktop$ timeout 60s docker create \
  --name na-create-probe \
  --network none \
  adosztal/network_automation:latest

echo "Exit status: $?"
Exit status: 124
```

```
vagrant@vagrant:~/Desktop$ echo "===== CHECK FAILED NETWORK AUTOMATION PROBE ====="
docker ps -a --filter name=na-create-probe --no-trunc

echo "===== UBUNTU IMAGE VOLUME CONFIGURATION ====="
docker image inspect gns3/ubuntu:resolute \
  --format 'Volumes={{json .Config.Volumes}}'

echo "===== TEST UBUNTU CONTAINER CREATION ====="
timeout 30s docker create \
  --name ubuntu-create-probe-2 \
  --network none \
  gns3/ubuntu:resolute

echo "Exit status: $?"

echo "===== CHECK UBUNTU TEST CONTAINER ====="
docker ps -a --filter name=ubuntu-create-probe-2 --no-trunc
===== CHECK FAILED NETWORK AUTOMATION PROBE =====
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
===== UBUNTU IMAGE VOLUME CONFIGURATION =====
Volumes={"/root":{}}
===== TEST UBUNTU CONTAINER CREATION =====
50156b4c92e443c780d316b1755b41606bbe3713bb896cc880174efd1e79d044
Exit status: 0
===== CHECK UBUNTU TEST CONTAINER =====
CONTAINER ID                                                       IMAGE                  COMMAND                      CREATED         STATUS    PORTS     NAMES
50156b4c92e443c780d316b1755b41606bbe3713bb896cc880174efd1e79d044   gns3/ubuntu:resolute   "sh -c 'cd; exec bash -i'"   4 seconds ago   Created             ubuntu-create-probe-2
vagrant@vagrant:~/Desktop$ timeout 60s docker create \
  --name na-nocopy-probe \
  --network none \
  --mount type=volume,dst=/etc,volume-nocopy \
  --mount type=volume,dst=/root,volume-nocopy \
  --mount type=volume,dst=/usr,volume-nocopy \
  adosztal/network_automation:latest

echo "Exit status: $?"
317e35593d958f3554cf5fac24cd7094bcea095d2aec5a491e15bf68fdea0b34
Exit status: 0
```

```
vagrant@vagrant:~/Desktop$ docker pull breizhlandocker/network_automation:latest
latest: Pulling from breizhlandocker/network_automation
a73210100aee: Pull complete 
e020dfb56ccd: Pull complete 
Digest: sha256:24572c60ecc6a1cc4665d70b73021c4b741623a643f3a27c45dd791f3dedf0ec
Status: Downloaded newer image for breizhlandocker/network_automation:latest
docker.io/breizhlandocker/network_automation:latest
vagrant@vagrant:~/Desktop$ docker image inspect breizhlandocker/network_automation:latest \
  --format 'Size={{.Size}} Architecture={{.Architecture}} Volumes={{json .Config.Volumes}}'
Size=1092427967 Architecture=amd64 Volumes={"/root":{}}
vagrant@vagrant:~/Desktop$ docker image inspect breizhlandocker/network_automation:latest \
  --format 'Entrypoint={{json .Config.Entrypoint}} Cmd={{json .Config.Cmd}}'
Entrypoint=["/usr/local/bin/entrypoint.sh"] Cmd=["bash","-i"]
vagrant@vagrant:~/Desktop$ timeout 60s docker create \
  --name na-new-probe \
  --network none \
  breizhlandocker/network_automation:latest

echo "Exit status: $?"
9277d39a57472c64e4ffb80843d60d79e4c15ab0fd39b1ada065576c09fcec9d
Exit status: 0
vagrant@vagrant:~/Desktop$ docker ps -a --filter name=na-new-probe
CONTAINER ID   IMAGE                                       COMMAND                  CREATED          STATUS    PORTS     NAMES
9277d39a5747   breizhlandocker/network_automation:latest   "/usr/local/bin/entr…"   11 seconds ago   Created             na-new-probe
vagrant@vagrant:~/Desktop$ tail -F ~/.config/GNS3/2.2/gns3_server.log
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
^C
```

```
vagrant@vagrant:~/Desktop$ docker ps -a --no-trunc
CONTAINER ID                                                       IMAGE                                       COMMAND                                    CREATED             STATUS             PORTS     NAMES
494306f85da080a78a53608dd0c6e1e382e924413df4bbe8d24e1a7e722928b0   adosztal/network_automation:latest          "/gns3/init.sh sh -c 'cd; exec bash -i'"   8 minutes ago       Created                      GNS3.NetworkAutomationUpdated-1.83e9c73d-e612-417e-b361-289025b4b940
9277d39a57472c64e4ffb80843d60d79e4c15ab0fd39b1ada065576c09fcec9d   breizhlandocker/network_automation:latest   "/usr/local/bin/entrypoint.sh bash -i"     11 minutes ago      Created                      na-new-probe
317e35593d958f3554cf5fac24cd7094bcea095d2aec5a491e15bf68fdea0b34   adosztal/network_automation:latest          "sh -c 'cd; exec bash -i'"                 17 minutes ago      Created                      na-nocopy-probe
50156b4c92e443c780d316b1755b41606bbe3713bb896cc880174efd1e79d044   gns3/ubuntu:resolute                        "sh -c 'cd; exec bash -i'"                 19 minutes ago      Created                      ubuntu-create-probe-2
b78b5b287cbe2d22aef21184ed9677739b602a71afa588503a19cd1a654fef85   adosztal/network_automation:latest          "sh -c 'cd; exec bash -i'"                 21 minutes ago      Created                      na-create-probe
370769ab597d413c880f246ff226ecb8b862ffcc2c3fab8c80022e964839067d   adosztal/network_automation:latest          "/gns3/init.sh sh -c 'cd; exec bash -i'"   35 minutes ago      Created                      GNS3.NetworkAutomation-4.83e9c73d-e612-417e-b361-289025b4b940
18ca29f823a3a9bca6d030655ffc421480b828eea5b2666b6dd9b412eafdb9a5   adosztal/network_automation:latest          "/gns3/init.sh sh -c 'cd; exec bash -i'"   41 minutes ago      Created                      GNS3.NetworkAutomation-3.83e9c73d-e612-417e-b361-289025b4b940
b968c8e1de34c53d1dc710901a208f1e6a13facffac67abac8e60fd7db6313a5   adosztal/network_automation:latest          "/gns3/init.sh sh -c 'cd; exec bash -i'"   43 minutes ago      Created                      GNS3.NetworkAutomation-2.83e9c73d-e612-417e-b361-289025b4b940
ea359a5105e4958d8ed53d1e866b16befb20d0409f7cd0fef952af2980b4ffbe   adosztal/network_automation:latest          "/gns3/init.sh sh -c 'cd; exec bash -i'"   44 minutes ago      Created                      GNS3.NetworkAutomation-1.83e9c73d-e612-417e-b361-289025b4b940
27aa9e2908fd17c06f3341b1c15891d7b395f69b3dea01f14910d440aa3c0e27   gns3/ubuntu:resolute                        "/gns3/init.sh sh -c 'cd; exec bash -i'"   About an hour ago   Up About an hour             GNS3.UbuntuDockerGuest-1.83e9c73d-e612-417e-b361-289025b4b940
```

```
vagrant@vagrant:~/Desktop$ docker ps -a --filter "name=NetworkAutomationUpdated" \
  --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}'
NAMES                                                                  IMAGE                                STATUS
GNS3.NetworkAutomationUpdated-4.83e9c73d-e612-417e-b361-289025b4b940   adosztal/network_automation:latest   Created
GNS3.NetworkAutomationUpdated-3.83e9c73d-e612-417e-b361-289025b4b940   adosztal/network_automation:latest   Created
GNS3.NetworkAutomationUpdated-2.83e9c73d-e612-417e-b361-289025b4b940   adosztal/network_automation:latest   Created
GNS3.NetworkAutomationUpdated-1.83e9c73d-e612-417e-b361-289025b4b940   adosztal/network_automation:latest   Created
vagrant@vagrant:~/Desktop$ curl -sS -u admin \
"http://127.0.0.1:3080/v2/templates/036ad336-cf1d-434b-96b5-5c4241a361d7" \
-o /tmp/gns3-template.json \
-w "HTTP status: %{http_code}\n"
Enter host password for user 'admin':
HTTP status: 401
vagrant@vagrant:~/Desktop$ python3 -c '
import json
p = "/tmp/gns3-template.json"
d = json.load(open(p))
for key in ["name", "template_id", "image", "compute_id", "adapters", "start_command"]:
    print(f"{key}: {d.get(key)}")
'
Traceback (most recent call last):
  File "<string>", line 4, in <module>
  File "/usr/lib/python3.12/json/__init__.py", line 293, in load
    return loads(fp.read(),
           ^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/json/__init__.py", line 346, in loads
    return _default_decoder.decode(s)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/json/decoder.py", line 337, in decode
    obj, end = self.raw_decode(s, idx=_w(s, 0).end())
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/lib/python3.12/json/decoder.py", line 355, in raw_decode
    raise JSONDecodeError("Expecting value", s, err.value) from None
json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```

```
vagrant@vagrant:~/Desktop$ docker ps -a --format 'table {{.ID}}\t{{.Image}}\t{{.Names}}\t{{.Status}}'
CONTAINER ID   IMAGE                                       NAMES                                                                  STATUS
d603488b1996   adosztal/network_automation:latest          GNS3.NetworkAutomationUpdated-5.83e9c73d-e612-417e-b361-289025b4b940   Up 3 minutes
c50a4f025a27   adosztal/network_automation:latest          GNS3.NetworkAutomationUpdated-4.83e9c73d-e612-417e-b361-289025b4b940   Created
e2f5bc2a85d3   adosztal/network_automation:latest          GNS3.NetworkAutomationUpdated-3.83e9c73d-e612-417e-b361-289025b4b940   Created
9a7c8fdbe2c0   adosztal/network_automation:latest          GNS3.NetworkAutomationUpdated-2.83e9c73d-e612-417e-b361-289025b4b940   Created
494306f85da0   adosztal/network_automation:latest          GNS3.NetworkAutomationUpdated-1.83e9c73d-e612-417e-b361-289025b4b940   Created
9277d39a5747   breizhlandocker/network_automation:latest   na-new-probe                                                           Created
317e35593d95   adosztal/network_automation:latest          na-nocopy-probe                                                        Created
50156b4c92e4   gns3/ubuntu:resolute                        ubuntu-create-probe-2                                                  Created
b78b5b287cbe   adosztal/network_automation:latest          na-create-probe                                                        Created
370769ab597d   adosztal/network_automation:latest          GNS3.NetworkAutomation-4.83e9c73d-e612-417e-b361-289025b4b940          Created
18ca29f823a3   adosztal/network_automation:latest          GNS3.NetworkAutomation-3.83e9c73d-e612-417e-b361-289025b4b940          Created
b968c8e1de34   adosztal/network_automation:latest          GNS3.NetworkAutomation-2.83e9c73d-e612-417e-b361-289025b4b940          Created
ea359a5105e4   adosztal/network_automation:latest          GNS3.NetworkAutomation-1.83e9c73d-e612-417e-b361-289025b4b940          Created
27aa9e2908fd   gns3/ubuntu:resolute                        GNS3.UbuntuDockerGuest-1.83e9c73d-e612-417e-b361-289025b4b940          Up About an hour
```