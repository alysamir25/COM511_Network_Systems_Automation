```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl create deployment nginx --image=nginx
deployment.apps/nginx created
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get pods
NAME                    READY   STATUS    RESTARTS   AGE
nginx-7f8fbb96d-wvc2l   1/1     Running   0          12s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all
NAME                        READY   STATUS    RESTARTS   AGE
pod/nginx-7f8fbb96d-wvc2l   1/1     Running   0          119s

NAME                 TYPE        CLUSTER-IP   EXTERNAL-IP   PORT(S)   AGE
service/kubernetes   ClusterIP   10.96.0.1    <none>        443/TCP   6m2s

NAME                    READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/nginx   1/1     1            1           119s

NAME                              DESIRED   CURRENT   READY   AGE
replicaset.apps/nginx-7f8fbb96d   1         1         1       119s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl describe pod nginx-7f8fbb96d-wvc2l
Name:             nginx-7f8fbb96d-wvc2l
Namespace:        default
Priority:         0
Service Account:  default
Node:             desktop-control-plane/172.18.0.2
Start Time:       Wed, 18 Nov 2026 08:54:49 +0000
Labels:           app=nginx
                  pod-template-hash=7f8fbb96d
Annotations:      <none>
Status:           Running
IP:               10.244.0.5
IPs:
  IP:           10.244.0.5
Controlled By:  ReplicaSet/nginx-7f8fbb96d
Containers:
  nginx:
    Container ID:   containerd://19305bdc5359685eddb74e5a047d83ad7f48e3448d406aed3eeadeb970c5cff7
    Image:          nginx
    Image ID:       docker.io/library/nginx@sha256:165ddde8751e75a1c907d24ef10d9f6deb08b57e0fe56caf67512486aff76d82
    Port:           <none>
    Host Port:      <none>
    State:          Running
      Started:      Wed, 18 Nov 2026 08:55:01 +0000
    Ready:          True
    Restart Count:  0
    Environment:    <none>
    Mounts:
      /var/run/secrets/kubernetes.io/serviceaccount from kube-api-access-h45fp (ro)
Conditions:
  Type                        Status
  PodReadyToStartContainers   True
  Initialized                 True
  Ready                       True
  ContainersReady             True
  PodScheduled                True
Volumes:
  kube-api-access-h45fp:
    Type:                    Projected (a volume that contains injected data from multiple sources)
    TokenExpirationSeconds:  3607
    ConfigMapName:           kube-root-ca.crt
    Optional:                false
    DownwardAPI:             true
QoS Class:                   BestEffort
Node-Selectors:              <none>
Tolerations:                 node.kubernetes.io/not-ready:NoExecute op=Exists for 300s
                             node.kubernetes.io/unreachable:NoExecute op=Exists for 300s
Events:
  Type    Reason     Age   From               Message
  ----    ------     ----  ----               -------
  Normal  Scheduled  14m   default-scheduler  Successfully assigned default/nginx-7f8fbb96d-wvc2l to desktop-control-plane
  Normal  Pulling    14m   kubelet            spec.containers{nginx}: Pulling image "nginx"
  Normal  Pulled     13m   kubelet            spec.containers{nginx}: Successfully pulled image "nginx" in 11.191s (11.191s including waiting). Image size: 63933865 bytes.
  Normal  Created    13m   kubelet            spec.containers{nginx}: Container created
  Normal  Started    13m   kubelet            spec.containers{nginx}: Container started
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl logs nginx-7f8fbb96d-wvc2l
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/11/18 08:55:01 [notice] 1#1: using the "epoll" event method
2026/11/18 08:55:01 [notice] 1#1: nginx/1.31.8
2026/11/18 08:55:01 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19)
2026/11/18 08:55:01 [notice] 1#1: OS: Linux 6.6.114.1-microsoft-standard-WSL2
2026/11/18 08:55:01 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1073741816:1073741816
2026/11/18 08:55:01 [notice] 1#1: start worker processes
2026/11/18 08:55:01 [notice] 1#1: start worker process 33
2026/11/18 08:55:01 [notice] 1#1: start worker process 34
2026/11/18 08:55:01 [notice] 1#1: start worker process 35
2026/11/18 08:55:01 [notice] 1#1: start worker process 36
2026/11/18 08:55:01 [notice] 1#1: start worker process 37
2026/11/18 08:55:01 [notice] 1#1: start worker process 38
2026/11/18 08:55:01 [notice] 1#1: start worker process 39
2026/11/18 08:55:01 [notice] 1#1: start worker process 40
2026/11/18 08:55:01 [notice] 1#1: start worker process 41
2026/11/18 08:55:01 [notice] 1#1: start worker process 42
2026/11/18 08:55:01 [notice] 1#1: start worker process 43
2026/11/18 08:55:01 [notice] 1#1: start worker process 44
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl logs -f nginx-7f8fbb96d-wvc2l
/docker-entrypoint.sh: /docker-entrypoint.d/ is not empty, will attempt to perform configuration
/docker-entrypoint.sh: Looking for shell scripts in /docker-entrypoint.d/
/docker-entrypoint.sh: Launching /docker-entrypoint.d/10-listen-on-ipv6-by-default.sh
10-listen-on-ipv6-by-default.sh: info: Getting the checksum of /etc/nginx/conf.d/default.conf
10-listen-on-ipv6-by-default.sh: info: Enabled listen on IPv6 in /etc/nginx/conf.d/default.conf
/docker-entrypoint.sh: Sourcing /docker-entrypoint.d/15-local-resolvers.envsh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/20-envsubst-on-templates.sh
/docker-entrypoint.sh: Launching /docker-entrypoint.d/30-tune-worker-processes.sh
/docker-entrypoint.sh: Configuration complete; ready for start up
2026/11/18 08:55:01 [notice] 1#1: using the "epoll" event method
2026/11/18 08:55:01 [notice] 1#1: nginx/1.31.8
2026/11/18 08:55:01 [notice] 1#1: built by gcc 14.2.0 (Debian 14.2.0-19)
2026/11/18 08:55:01 [notice] 1#1: OS: Linux 6.6.114.1-microsoft-standard-WSL2
2026/11/18 08:55:01 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 1073741816:1073741816
2026/11/18 08:55:01 [notice] 1#1: start worker processes
2026/11/18 08:55:01 [notice] 1#1: start worker process 33
2026/11/18 08:55:01 [notice] 1#1: start worker process 34
2026/11/18 08:55:01 [notice] 1#1: start worker process 35
2026/11/18 08:55:01 [notice] 1#1: start worker process 36
2026/11/18 08:55:01 [notice] 1#1: start worker process 37
2026/11/18 08:55:01 [notice] 1#1: start worker process 38
2026/11/18 08:55:01 [notice] 1#1: start worker process 39
2026/11/18 08:55:01 [notice] 1#1: start worker process 40
2026/11/18 08:55:01 [notice] 1#1: start worker process 41
2026/11/18 08:55:01 [notice] 1#1: start worker process 42
2026/11/18 08:55:01 [notice] 1#1: start worker process 43
2026/11/18 08:55:01 [notice] 1#1: start worker process 44
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1>  kubectl expose deployment nginx --port=80 --type=LoadBalancer
service/nginx exposed
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get pods
NAME                    READY   STATUS    RESTARTS   AGE
nginx-7f8fbb96d-wvc2l   1/1     Running   0          147m
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl delete pod nginx-7f8fbb96d-wvc2l
pod "nginx-7f8fbb96d-wvc2l" deleted from default namespace
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get pods
NAME                    READY   STATUS    RESTARTS   AGE
nginx-7f8fbb96d-k88cf   1/1     Running   0          7m36s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl delete service nginx
service "nginx" deleted from default namespace
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get pods
NAME                    READY   STATUS    RESTARTS   AGE
nginx-7f8fbb96d-k88cf   1/1     Running   0          30m
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl delete deployment nginx
deployment.apps "nginx" deleted from default namespace
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get pods
No resources found in default namespace.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> ls

    Directory: C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1


Mode                 LastWriteTime         Length Name
----                 -------------         ------ ----
d-----        18/11/2026     12:09                app
d-----        17/11/2026     20:43                k8s
-a----        17/11/2026     20:42            694 Dockerfile
-a----        17/11/2026     20:42           2559 README.md

```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> docker build -t k8s-demo-app:latest .
[+] Building 15.9s (11/11) FINISHED                                                                                  docker:desktop-linux
 => [internal] load build definition from Dockerfile                                                                                 0.1s
 => => transferring dockerfile: 733B                                                                                                 0.0s
 => [internal] load metadata for docker.io/library/node:20-alpine                                                                    1.8s
 => [internal] load .dockerignore                                                                                                    0.1s
 => => transferring context: 2B                                                                                                      0.0s
 => [1/6] FROM docker.io/library/node:20-alpine@sha256:fb4cd12c85ee03686f6af5362a0b0d56d50c58a04632e6c0fb8363f609372293             11.1s
 => => resolve docker.io/library/node:20-alpine@sha256:fb4cd12c85ee03686f6af5362a0b0d56d50c58a04632e6c0fb8363f609372293              0.0s
 => => extracting sha256:6a0ac1617861a677b045b7ff88545213ec31c0ff08763195a70a4a5adda577bb                                            0.2s
 => => sha256:fff4e2c1b189bf87d63ad8bd07f7f4eb288d6f2b6a07a8bb44c60e8c075d2096 445B / 445B                                           0.1s
 => => sha256:b2cbbfe903b0821005780971ddc5892edcc4ce74c5a48d82e1d2b382edac3122 1.26MB / 1.26MB                                       1.3s
 => => sha256:4feea04c154301db6f4a496efa397b3db96603b1c009c797cfdde77bea8b3287 43.23MB / 43.23MB                                    10.1s
 => => extracting sha256:4feea04c154301db6f4a496efa397b3db96603b1c009c797cfdde77bea8b3287                                            0.8s
 => => extracting sha256:b2cbbfe903b0821005780971ddc5892edcc4ce74c5a48d82e1d2b382edac3122                                            0.0s
 => => extracting sha256:fff4e2c1b189bf87d63ad8bd07f7f4eb288d6f2b6a07a8bb44c60e8c075d2096                                            0.0s
 => [internal] load build context                                                                                                    0.1s
 => => transferring context: 4.19kB                                                                                                  0.0s
 => [2/6] RUN addgroup -g 1001 -S nodejs &&     adduser -S nodejs -u 1001                                                            0.8s
 => [3/6] WORKDIR /app                                                                                                               0.1s
 => [4/6] COPY app/package*.json ./                                                                                                  0.0s
 => [5/6] COPY app/index.js ./                                                                                                       0.0s
 => [6/6] RUN chown -R nodejs:nodejs /app                                                                                            0.3s
 => exporting to image                                                                                                               1.3s
 => => exporting layers                                                                                                              0.2s
 => => exporting manifest sha256:7f97dcf37fdd367efc85c6ffde8bc2d20bfb8c7e126eda6b786f29f42c24d723                                    0.0s
 => => exporting config sha256:83ad90e273234dbec05170f4c18be557ea7c3e0ac39d1faebdb0fb22dd4745c3                                      0.0s
 => => exporting attestation manifest sha256:0007d832c2bf8260427ea3f7fdba08074db389b6a6b236071396e0125d2c1099                        0.0s
 => => exporting manifest list sha256:b3fa6d1a2541ddefae2ce1f9ce44e45f60f50b5d79dcaf4649e8fe95d8cc056a                               0.0s
 => => naming to docker.io/library/k8s-demo-app:latest                                                                               0.0s
 => => unpacking to docker.io/library/k8s-demo-app:latest                                                                            1.0s

View build details: docker-desktop://dashboard/build/desktop-linux/desktop-linux/2xa1a1lpyp2yei44d0etu4kdq
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> docker run -p 3000:3000 k8s-demo-app:latest
🚀 K8s Demo App v1.0.0 running on port 3000
   Health check: http://localhost:3000/health
   Readiness:    http://localhost:3000/ready
   Info:         http://localhost:3000/info

got 3 SIGTERM/SIGINTs, forcefully exiting
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> docker ps
CONTAINER ID   IMAGE                                              COMMAND                  CREATED              STATUS                    PORTS                                         NAMES
4fcf11848d41   k8s-demo-app:latest                                "docker-entrypoint.s…"   About a minute ago   Up 59 seconds (healthy)   0.0.0.0:3000->3000/tcp, [::]:3000->3000/tcp   peaceful_bose
eb3706d6c3ad   docker/desktop-cloud-provider-kind:v0.8.0          "/bin/cloud-provider…"   3 hours ago          Up 3 hours                2375-2376/tcp                                 kind-cloud-provider
0ca97933fdf8   docker/desktop-containerd-registry-mirror:v0.0.5   "/bin/registry"          3 hours ago          Up 3 hours (healthy)                                                    kind-registry-mirror
8952fbbf546f   kindest/node:v1.36.1                               "/usr/local/bin/entr…"   3 hours ago          Up 3 hours                127.0.0.1:54762->6443/tcp                     desktop-control-plane
11fc6143411f   postgres:15                                        "docker-entrypoint.s…"   6 days ago           Up 6 days                 0.0.0.0:5432->5432/tcp, [::]:5432->5432/tcp   solvantra-app-postgres-1
796595905ce8   redis:7                                            "docker-entrypoint.s…"   6 days ago           Up 6 days                 0.0.0.0:6379->6379/tcp, [::]:6379->6379/tcp   solvantra-app-redis-1
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> ^C
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1>
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> docker kill
docker: 'docker kill' requires at least 1 argument

Usage:  docker kill [OPTIONS] CONTAINER [CONTAINER...]

See 'docker kill --help' for more information
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> docker kill 4fcf11848d41
4fcf11848d41
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> docker ps
CONTAINER ID   IMAGE                                              COMMAND                  CREATED       STATUS                 PORTS                                         NAMES
eb3706d6c3ad   docker/desktop-cloud-provider-kind:v0.8.0          "/bin/cloud-provider…"   3 hours ago   Up 3 hours             2375-2376/tcp                                 kind-cloud-provider
0ca97933fdf8   docker/desktop-containerd-registry-mirror:v0.0.5   "/bin/registry"          3 hours ago   Up 3 hours (healthy)                                                 kind-registry-mirror
8952fbbf546f   kindest/node:v1.36.1                               "/usr/local/bin/entr…"   3 hours ago   Up 3 hours             127.0.0.1:54762->6443/tcp                     desktop-control-plane
11fc6143411f   postgres:15                                        "docker-entrypoint.s…"   6 days ago    Up 6 days              0.0.0.0:5432->5432/tcp, [::]:5432->5432/tcp   solvantra-app-postgres-1
796595905ce8   redis:7                                            "docker-entrypoint.s…"   6 days ago    Up 6 days              0.0.0.0:6379->6379/tcp, [::]:6379->6379/tcp   solvantra-app-redis-1
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> # Create namespace
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl apply -f k8s/namespace.yaml
namespace/k8s-demo created
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> # Deploy all resources
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl apply -f k8s/configmap.yaml
configmap/app-config created
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl apply -f k8s/deployment.yaml
deployment.apps/k8s-demo-app created
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl apply -f k8s/service.yaml
service/k8s-demo-service created
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> # Check status
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all -n k8s-demo
NAME                                READY   STATUS              RESTARTS   AGE
pod/k8s-demo-app-794cc59779-dsbfj   0/1     ContainerCreating   0          4s
pod/k8s-demo-app-794cc59779-tpxsv   0/1     ContainerCreating   0          4s
pod/k8s-demo-app-794cc59779-ztnzn   0/1     ContainerCreating   0          4s

NAME                       TYPE           CLUSTER-IP      EXTERNAL-IP   PORT(S)        AGE
service/k8s-demo-service   LoadBalancer   10.96.201.128   172.18.0.5    80:31605/TCP   4s

NAME                           READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/k8s-demo-app   0/3     3            0           4s

NAME                                      DESIRED   CURRENT   READY   AGE
replicaset.apps/k8s-demo-app-794cc59779   3         3         0       4s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl scale deployment k8s-demo-app -n k8s-demo --replicas=5
deployment.apps/k8s-demo-app scaled
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all -n k8s-demo
NAME                                READY   STATUS    RESTARTS   AGE
pod/k8s-demo-app-794cc59779-bgpqs   1/1     Running   0          37s
pod/k8s-demo-app-794cc59779-dsbfj   1/1     Running   0          83s
pod/k8s-demo-app-794cc59779-rxhhd   1/1     Running   0          37s
pod/k8s-demo-app-794cc59779-tpxsv   1/1     Running   0          83s
pod/k8s-demo-app-794cc59779-ztnzn   1/1     Running   0          83s

NAME                       TYPE           CLUSTER-IP      EXTERNAL-IP   PORT(S)        AGE
service/k8s-demo-service   LoadBalancer   10.96.201.128   172.18.0.5    80:31605/TCP   83s

NAME                           READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/k8s-demo-app   5/5     5            5           83s

NAME                                      DESIRED   CURRENT   READY   AGE
replicaset.apps/k8s-demo-app-794cc59779   5         5         5       83s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl scale deployment k8s-demo-app -n k8s-demo --replicas=4
deployment.apps/k8s-demo-app scaled
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all -n k8s-demo     NAME                                READY   STATUS    RESTARTS   AGE
pod/k8s-demo-app-794cc59779-bgpqs   1/1     Running   0          51s
pod/k8s-demo-app-794cc59779-dsbfj   1/1     Running   0          97s
pod/k8s-demo-app-794cc59779-rxhhd   1/1     Running   0          51s
pod/k8s-demo-app-794cc59779-tpxsv   1/1     Running   0          97s

NAME                       TYPE           CLUSTER-IP      EXTERNAL-IP   PORT(S)        AGE
service/k8s-demo-service   LoadBalancer   10.96.201.128   172.18.0.5    80:31605/TCP   97s

NAME                           READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/k8s-demo-app   4/4     4            4           97s

NAME                                      DESIRED   CURRENT   READY   AGE
replicaset.apps/k8s-demo-app-794cc59779   4         4         4       97s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get pods -n k8s-demo -o wide
NAME                            READY   STATUS    RESTARTS   AGE     IP            NODE                    NOMINATED NODE   READINESS GATES
k8s-demo-app-794cc59779-bgpqs   1/1     Running   0          3m29s   10.244.0.11   desktop-control-plane   <none>           <none>
k8s-demo-app-794cc59779-dsbfj   1/1     Running   0          4m15s   10.244.0.8    desktop-control-plane   <none>           <none>
k8s-demo-app-794cc59779-rxhhd   1/1     Running   0          3m29s   10.244.0.10   desktop-control-plane   <none>           <none>
k8s-demo-app-794cc59779-tpxsv   1/1     Running   0          4m15s   10.244.0.9    desktop-control-plane   <none>           <none>
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get svc -n k8s-demo
NAME               TYPE           CLUSTER-IP      EXTERNAL-IP   PORT(S)        AGE
k8s-demo-service   LoadBalancer   10.96.201.128   172.18.0.5    80:31605/TCP   6m8s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all -n k8s-demo
NAME                                READY   STATUS    RESTARTS   AGE
pod/k8s-demo-app-794cc59779-bgpqs   1/1     Running   0          6m34s
pod/k8s-demo-app-794cc59779-dsbfj   1/1     Running   0          7m20s
pod/k8s-demo-app-794cc59779-rxhhd   1/1     Running   0          6m34s
pod/k8s-demo-app-794cc59779-tpxsv   1/1     Running   0          7m20s

NAME                       TYPE           CLUSTER-IP      EXTERNAL-IP   PORT(S)        AGE
service/k8s-demo-service   LoadBalancer   10.96.201.128   172.18.0.5    80:31605/TCP   7m20s

NAME                           READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/k8s-demo-app   4/4     4            4           7m20s

NAME                                      DESIRED   CURRENT   READY   AGE
replicaset.apps/k8s-demo-app-794cc59779   4         4         4       7m20s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get pods -n k8s-demo -o wide
NAME                            READY   STATUS    RESTARTS   AGE     IP            NODE                    NOMINATED NODE   READINESS GATES
k8s-demo-app-794cc59779-bgpqs   1/1     Running   0          6m41s   10.244.0.11   desktop-control-plane   <none>           <none>
k8s-demo-app-794cc59779-dsbfj   1/1     Running   0          7m27s   10.244.0.8    desktop-control-plane   <none>           <none>
k8s-demo-app-794cc59779-rxhhd   1/1     Running   0          6m41s   10.244.0.10   desktop-control-plane   <none>           <none>
k8s-demo-app-794cc59779-tpxsv   1/1     Running   0          7m27s   10.244.0.9    desktop-control-plane   <none>           <none>
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get pods -n k8s-demo -w
NAME                            READY   STATUS    RESTARTS   AGE
k8s-demo-app-794cc59779-bgpqs   1/1     Running   0          6m49s
k8s-demo-app-794cc59779-dsbfj   1/1     Running   0          7m35s
k8s-demo-app-794cc59779-rxhhd   1/1     Running   0          6m49s
k8s-demo-app-794cc59779-tpxsv   1/1     Running   0          7m35s
k8s-demo-app-794cc59779-bgpqs   1/1     Running   0          7m35s
k8s-demo-app-794cc59779-rxhhd   1/1     Running   0          7m41s
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl logs -f k8s-demo-app-794cc59779-bgpqs -n k8s-demo
🚀 K8s Demo App v1.0.0 running on port 3000
   Health check: http://localhost:3000/health
   Readiness:    http://localhost:3000/ready
   Info:         http://localhost:3000/info
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all -n k8s-demo     NAME                                READY   STATUS    RESTARTS   AGE
pod/k8s-demo-app-794cc59779-bgpqs   1/1     Running   0          9m45s
pod/k8s-demo-app-794cc59779-dsbfj   1/1     Running   0          10m
pod/k8s-demo-app-794cc59779-rxhhd   1/1     Running   0          9m45s
pod/k8s-demo-app-794cc59779-tpxsv   1/1     Running   0          10m

NAME                       TYPE           CLUSTER-IP      EXTERNAL-IP   PORT(S)        AGE
service/k8s-demo-service   LoadBalancer   10.96.201.128   172.18.0.5    80:31605/TCP   10m

NAME                           READY   UP-TO-DATE   AVAILABLE   AGE
deployment.apps/k8s-demo-app   4/4     4            4           10m

NAME                                      DESIRED   CURRENT   READY   AGE
replicaset.apps/k8s-demo-app-794cc59779   4         4         4       10m
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl delete -f k8s/
configmap "app-config" deleted from k8s-demo namespace
deployment.apps "k8s-demo-app" deleted from k8s-demo namespace
namespace "k8s-demo" deleted
service "k8s-demo-service" deleted from k8s-demo namespace
Error from server (NotFound): error when deleting "k8s\\hpa.yaml": horizontalpodautoscalers.autoscaling "k8s-demo-hpa" not found
Error from server (NotFound): error when deleting "k8s\\ingress.yaml": ingresses.networking.k8s.io "k8s-demo-ingress" not found
resource mapping not found for name: "" namespace: "" from "k8s\\kustomization.yaml": no matches for kind "Kustomization" in version "kustomize.config.k8s.io/v1beta1"
ensure CRDs are installed first
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all -n k8s-demo     No resources found in k8s-demo namespace.
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all                 NAME                 TYPE        CLUSTER-IP   EXTERNAL-IP   PORT(S)   AGE
service/kubernetes   ClusterIP   10.96.0.1    <none>        443/TCP   3h33m
```

```
PS C:\devel\gitrepos\COM511_Network_Systems_Automation\myPracticeCourseWork\session8\kubernetes-example1> kubectl get all
E1118 12:24:52.906966   34288 memcache.go:265] "Unhandled Error" err="couldn't get current server API group list: Get \"http://localhost:8080/api?timeout=32s\": dial tcp [::1]:8080: connectex: No connection could be made because the target machine actively refused it."
E1118 12:24:52.908582   34288 memcache.go:265] "Unhandled Error" err="couldn't get current server API group list: Get \"http://localhost:8080/api?timeout=32s\": dial tcp [::1]:8080: connectex: No connection could be made because the target machine actively refused it."
E1118 12:24:52.909668   34288 memcache.go:265] "Unhandled Error" err="couldn't get current server API group list: Get \"http://localhost:8080/api?timeout=32s\": dial tcp [::1]:8080: connectex: No connection could be made because the target machine actively refused it."
E1118 12:24:52.911288   34288 memcache.go:265] "Unhandled Error" err="couldn't get current server API group list: Get \"http://localhost:8080/api?timeout=32s\": dial tcp [::1]:8080: connectex: No connection could be made because the target machine actively refused it."
E1118 12:24:52.912345   34288 memcache.go:265] "Unhandled Error" err="couldn't get current server API group list: Get \"http://localhost:8080/api?timeout=32s\": dial tcp [::1]:8080: connectex: No connection could be made because the target machine actively refused it."
Unable to connect to the server: dial tcp [::1]:8080: connectex: No connection could be made because the target machine actively refused it.
```