[Personal Learning Record](../../personal_journal/personal_journal.md) | [Session Notes](../sessions/README.md) 

# Session 8

## Topics covered
*What topics were covered in this session*

- **Exercise 8.1:** basic `kubectl` commands against a single-node Kubernetes cluster in Docker Desktop (kind, Kubernetes v1.36.1).
- **Exercise 8.2:** deploying `kubernetes-example1` from YAML manifests (namespace, ConfigMap, Deployment, Service), then scaling it.
- Kubernetes architecture: control plane (API server, etcd, scheduler, controller managers) and worker nodes (kubelet, container runtime, kube-proxy).
- Core objects: Pod, ReplicaSet, Deployment, Service, Namespace, ConfigMap.
- The declarative model: I describe the desired state in YAML and Kubernetes keeps the actual state matching it.
- How Kubernetes differs from Docker Compose.


## Personal Notes and research following this session
*Which class sessions and personal research refers to technology in this proposal. Link to examples.*

- Kubernetes is an open-source platform that automates the deployment, scaling and management of containerised applications. It came from Google's Borg and is now run by the CNCF (Kubernetes n.d.).
- **Docker Compose vs Kubernetes:** Compose (Session 6) starts a set of containers on one host and stops there. Kubernetes runs across many nodes and keeps checking that what is running matches the YAML. If a pod dies, it starts another one. Compose is enough for the two proxy servers in a regional office; Kubernetes suits the core data centre, where 2 new servers arrive every week.
- **Lighter options I noted for later:** K3s and MicroK8s are small Kubernetes distributions aimed at edge sites and single servers. These could fit a regional office rack better than full Kubernetes. *Not tested.*
- The `deployment.yaml` in the example already follows good practice: rolling updates with `maxUnavailable: 0` (no downtime during an update), liveness and readiness probes on `/health` and `/ready`, CPU/memory limits, and a non-root security context (`runAsUser: 1001`, no privilege escalation, read-only root filesystem).
- Links to the case study:
  - CR5/CR6 (deploy software as containers using standard orchestration): Kubernetes is the industry-standard orchestrator.
  - CR7 (configuration from Git): the manifests are plain YAML files, so they can live in the Git repository and be applied with `kubectl apply -f k8s/`. A GitOps tool such as Argo CD or Flux could apply them automatically when Git changes. *Not tested.*
  - CR3 (monitoring): the probes give Kubernetes its own health checks, and `kubectl get`/`describe`/`logs` show state and events.


## Exercises and results
*What exercises did you complete. What results. Screen shots and notes*

**8.1 – kubectl basics (default namespace)**
- `kubectl create deployment nginx --image=nginx` created a deployment. `kubectl get pods` showed `nginx-7f8fbb96d-wvc2l` as `1/1 Running` after 12 s.
- `kubectl get all` showed the pod, Deployment, ReplicaSet and the built-in `kubernetes` ClusterIP service. The Docker Desktop Kubernetes page showed the cluster as Active, type kind, 1 node, v1.36.1 (screenshot 095205).
- `kubectl describe pod` showed the life-cycle events: Scheduled, Pulling, Pulled (63.9 MB image in 11.2 s), Created, Started. The pod got IP 10.244.0.5 on node `desktop-control-plane`.
- `kubectl logs` (and `logs -f`) showed nginx 1.31.8 starting 12 worker processes.
- `kubectl expose deployment nginx --port=80 --type=LoadBalancer` published the service. The nginx welcome page loaded at `http://localhost` (screenshot 103603).
- **Self-healing test:** `kubectl delete pod nginx-7f8fbb96d-wvc2l` removed the pod. `kubectl get pods` then showed a new pod, `nginx-7f8fbb96d-k88cf`, `1/1 Running`. I did not start it myself: the ReplicaSet replaced it.
- Clean-up: I deleted the service, then the deployment. `kubectl get pods` returned "No resources found".

**8.2 – kubernetes-example1 (k8s-demo namespace)**
- `docker build -t k8s-demo-app:latest .` built the Node.js app image (node:20-alpine, 6 steps, 15.9 s). The Dockerfile runs the app as a non-root `nodejs` user (UID 1001).
- `docker run -p 3000:3000 k8s-demo-app:latest` ran it as a plain container first. `docker ps` showed it as `(healthy)`, and `http://localhost:3000` showed the K8s Demo App v1.0.0 page with the container ID as the hostname (screenshot 121137). I then stopped it with `docker kill`.
- I applied the manifests one by one: `namespace.yaml` (k8s-demo), `configmap.yaml` (app-config), `deployment.yaml` (k8s-demo-app) and `service.yaml` (k8s-demo-service).
- `kubectl get all -n k8s-demo` showed 3 pods in `ContainerCreating`, then Running, with a LoadBalancer service on external IP 172.18.0.5, port `80:31605/TCP`.
- **Scaling test:** `kubectl scale ... --replicas=5` gave `5/5` pods. `--replicas=4` removed one, giving `4/4`. Each scale was one command and took seconds.
- `kubectl get pods -o wide` showed the 4 pods on IPs 10.244.0.8 to 10.244.0.11, all on the one node `desktop-control-plane`.
- `http://localhost` showed "Running on Kubernetes!" with hostname `k8s-demo-app-794cc59779-rxhhd`, a pod name, so the request went through the Service to one of the replicas (screenshot 121822).
- `kubectl delete -f k8s/` removed the ConfigMap, Deployment, Service and namespace.

**Things that did not go to plan**
- The `delete -f k8s/` step printed errors for `hpa.yaml` and `ingress.yaml` ("not found"), because I never applied them. It also printed "no matches for kind Kustomization", because `kustomization.yaml` is a config file for `kubectl apply -k`, not a cluster object. So **autoscaling (HPA) and Ingress were not tested.**
- `deployment.yaml` pulls `ghcr.io/shazforiot/k8s-beginner-project:main`, not the `k8s-demo-app:latest` image I built locally. The pods therefore ran the published image of the same app, not my build.
- My last `kubectl get all` failed with "dial tcp [::1]:8080 ... actively refused it". The cluster had been stopped, and with no cluster `kubectl` falls back to `localhost:8080`. This was not a fault in the deployment.
- I did not try the stretch task (converting a Docker Compose example into Kubernetes).


## Summary of learning
*What did you learn through these exercises*

- Kubernetes works from desired state. I never restarted the deleted nginx pod; the ReplicaSet did it on its own. That is the "minimal staff involvement" the case study asks for.
- Scaling is one command (`--replicas=5`), and the Service keeps the same address while pods come and go behind it. For Sirius, growing the core apps is just a number in a YAML file in Git, not a new server build.
- The same YAML files built the whole app, and one command (`delete -f k8s/`) removed it cleanly. That makes the deployment repeatable, which is infrastructure as code.
- Compose and Kubernetes each have a place. Compose was simpler in Session 6 and is enough for a small edge site. Kubernetes adds self-healing, scaling and rolling updates, but it brings more parts to learn and run.
- My test cluster had only one node, so I could not see pods move to another node when a node fails. A real core cluster needs at least 3 control-plane nodes plus worker nodes.
- Next steps to close the gaps: apply `hpa.yaml` (needs metrics-server) and `ingress.yaml`, point `deployment.yaml` at my own image, and try a GitOps tool so the cluster updates automatically from Git (CR7).
