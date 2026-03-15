# minikube-lab

Kubernetes hands-on lab focused on scaling, persistence, and ingress networking. Hosted on dedicated hardware (HP EliteBook, 32GB RAM).

## 🛠 Tech Stack
* **Runtime:** Minikube (Docker driver)
* **OS:** Ubuntu 24.04 LTS
* **Tools:** kubectl, k9s, Nginx Ingress

## 🏗 Key Features
### 1. Scaling & HA
* Managing 5+ replicas per Deployment.
* Automated recovery testing (self-healing).

### 2. Persistence
* PV/PVC implementation for stateful workloads.
* Host-path mapping (`/mnt/data`) for data durability across pod lifecycles.

### 3. Networking
* Ingress Controller configuration for virtual hosting.
* Local DNS mapping for `*.test` domains.
* Routing via standard ports (80/443).

## 📂 Project Structure
* `/01-nginx-scaling`: Deployment & Service manifests.
* `/02-persistence`: PV, PVC, and VolumeMount configurations.
* `/03-ingress`: Ingress rules and networking.
* `/scripts`: Bash automation for lab setup.

## Usage
```bash
# Setup host storage
sudo mkdir -p /mnt/data && sudo chmod 777 /mnt/data
```
# Start cluster
```
minikube start --cpus=4 --memory=8192
minikube addons enable ingress
```
# Mount host path (Keep terminal open)
```
minikube mount /mnt/data:/mnt/data
```
# Apply manifests
```
kubectl apply -f .
```

## 🗺️ Roadmap

### Phase 1: Basics (Completed ✅)
- [x] Multi-replica Deployment (Scaling)
- [x] Persistent Volumes & Claims (HostPath)
- [x] Ingress Controller setup & Local DNS

### Phase 2: Security & Observability (In Progress 🏗️)
- [ ] **Cert-Manager:** Automate self-signed TLS/SSL certificates.
- [ ] **Secrets Management:** Secure handling of API keys and credentials.
- [ ] **Monitoring:** Deploy Prometheus and Grafana for resource tracking.

### Phase 3: Advanced Workloads
- [ ] **StatefulSets:** Deploy a clustered PostgreSQL database.
- [ ] **ConfigMaps:** Decouple application configuration from code.
- [ ] **Helm:** Package the lab manifests into Helm charts.

### Phase 4: Automation (CI/CD)
- [ ] **GitHub Actions:** Linting and validating YAML manifests.
- [ ] **ArgoCD:** Implementation of GitOps for automatic synchronization.
