# DevOps Labs

A practical collection of four hands-on DevOps labs covering version control, CI/CD, containerization, Kubernetes, infrastructure automation, monitoring, DevSecOps, deployment strategies, and operational practices.

This repository contains source code, configuration files, implementation screenshots, and section-wise reports documenting the work completed in each lab.

## Project Overview

| Lab | Description | Technologies |
|---|---|---|
| **Lab 1: Git & CI/CD** | Version control, Python application, automated testing, and Jenkins pipelines | Git, GitHub, Python, Jenkins |
| **Lab 2: Containerization & Kubernetes** | Docker images and containers, Compose, Kubernetes deployment, scaling, rollback, and CI/CD | Docker, Docker Compose, Kubernetes, Minikube, GitHub Actions |
| **Lab 3: Advanced DevOps** | Configuration management, infrastructure provisioning, logging, security, monitoring, and testing | Ansible, Terraform, ELK, Jenkins, Prometheus, Grafana, Selenium |
| **Lab 4: Advanced Deployment & Operations** | Disaster recovery, automated testing and CI/CD, Blue-Green deployment, GitOps, deployment strategy analysis, Kubernetes Secret management, and Canary deployment | Docker, Python, pytest, Jenkins, Git, Kubernetes, Minikube, PowerShell, NGINX |

## Repository Structure

```text
DevOps-Labs/
│
├── Lab-1/
│   ├── DevOps_Lab1_Reports/
│   ├── Jenkinsfile
│   ├── app.py
│   ├── test_app.py
│   └── requirements.txt
│
├── Lab-2/
│   ├── Configuration_Files/
│   │   ├── CI_CD/
│   │   ├── Docker/
│   │   └── Kubernetes/
│   ├── Reports/
│   └── Screenshots/
│
├── Lab-3/
│   ├── Section_1_Ansible/
│   ├── Section_2_Terraform/
│   ├── Section_3_ELK/
│   ├── Section_4_DevSecOps/
│   ├── Section_5_Prometheus_Grafana/
│   ├── Section_6_FeatureFlags_Testing/
│   ├── Section_7_Final_Report/
│   ├── Reports/
│   └── screenshots/
│
├── Lab-4/
│   ├── Section1_DR/
│   ├── Section2_CICD/
│   ├── Section3_BlueGreen/
│   ├── Section4_GitOps/
│   ├── Section5_Report/
│   ├── Section6_Secrets/
│   ├── Section7_Canary/
│   ├── reports/
│   └── screenshots/
│
├── .gitignore
└── README.md
```

## Lab Implementations

### Lab 1: Git, Python & Jenkins CI/CD

- Initialized and managed Git repositories.
- Practiced commits, branching, merging, and GitHub integration.
- Developed a Python application with automated test cases.
- Installed and configured Jenkins.
- Created a Jenkins pipeline using a Jenkinsfile.
- Executed pipeline stages and verified builds through console output.

### Lab 2: Containerization & Kubernetes Orchestration

- Built Docker images and managed container lifecycles.
- Worked with Docker Hub and image layers.
- Used Docker Compose to manage multiple services.
- Implemented persistent storage using volumes and bind mounts.
- Configured Docker networking and container communication.
- Deployed an NGINX application using Kubernetes and Minikube.
- Practiced rolling updates, rollbacks, and deployment scaling.
- Configured a CI/CD workflow using GitHub Actions and a self-hosted runner.

### Lab 3: Advanced DevOps & DevSecOps

- **Ansible:** Created playbooks and inventory configuration for automation.
- **Terraform:** Provisioned local resources using Infrastructure as Code.
- **ELK Stack:** Configured Elasticsearch, Logstash, and Kibana for centralized logging.
- **DevSecOps:** Integrated security scanning into a Jenkins pipeline.
- **Monitoring:** Configured Prometheus and Grafana for monitoring and visualization.
- **Feature Flags & Testing:** Implemented feature flag functionality and explored load testing and Selenium-based testing.

### Lab 4: Advanced Deployment & Operations

- **Disaster Recovery:** Created an application backup, restored it, and demonstrated failover using primary and secondary NGINX services.
- **Automated Testing & CI/CD:** Built a Python calculator, ran automated tests with pytest, and configured a Jenkins pipeline for testing and deployment.
- **Blue-Green Deployment:** Set up separate Blue and Green NGINX environments and switched the router configuration between application versions.
- **GitOps:** Stored deployment configuration in Git, simulated configuration drift, and used a PowerShell reconciliation script to restore the committed configuration. Reconciliation in this lab is manually triggered, not a continuously running GitOps controller.
- **Advanced Deployment Strategies:** Documented and compared Rolling, Blue-Green, Canary, A/B Testing, and Recreate deployment strategies.
- **Kubernetes Secret Management:** Created a Kubernetes Secret and made it available to a demonstration pod through environment variables.
- **Canary Deployment:** Deployed stable and canary application versions, tested responses through a Kubernetes Service, and demonstrated promotion of the canary version.

## Getting Started

### Prerequisites

Install the tools required for the respective lab:

- Git and GitHub
- Python 3 and pip
- Java and Jenkins
- Docker Desktop and Docker Compose
- kubectl and Minikube
- Ansible
- Terraform

Some tools are required only for specific sections. Ansible commands may require a compatible Linux or WSL environment. Kubernetes sections require a working Kubernetes context and a running cluster.

### Clone the Repository

```bash
git clone https://github.com/vishusehgal79/DevOps-Labs.git
cd DevOps-Labs
```

## How to Run

The following commands demonstrate selected execution steps for each lab. Run commands from the specified directories and review the section files before applying configurations.

### 1. Lab 1: Python Application

```powershell
cd Lab-1

python -m venv venv
.\venv\Scripts\Activate.ps1

pip install -r requirements.txt
pytest
python app.py
```

To execute the CI/CD workflow, configure Jenkins with the repository and use the `Lab-1/Jenkinsfile` as the pipeline definition.

### 2. Lab 2: Docker & Kubernetes

**Docker**

```powershell
cd Lab-2/Configuration_Files/Docker

docker build -t lab2-nginx:v1 .
docker run -d --name lab2-nginx-container -p 8081:80 lab2-nginx:v1
```

Access the application at `http://localhost:8081`.

**Docker Compose**

```powershell
docker compose up -d
docker compose ps
docker compose down
```

Run these commands from the Docker configuration directory.

**Kubernetes with Minikube**

```powershell
minikube start --driver=docker

cd ../Kubernetes
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

kubectl get deployments
kubectl get pods
kubectl get services

minikube service nginx-service
```

**Deployment Management**

```powershell
kubectl rollout status deployment/nginx-deployment
kubectl rollout undo deployment/nginx-deployment
kubectl scale deployment/nginx-deployment --replicas=3
```

### 3. Lab 3: Automation & Monitoring

**Ansible**

From `Lab-3/Section_1_Ansible`:

```bash
ansible-playbook -i inventory.ini site.yml
```

**Terraform**

From `Lab-3/Section_2_Terraform`:

```bash
terraform init
terraform plan
terraform apply
```

To remove the resources created by Terraform:

```bash
terraform destroy
```

**ELK Stack**

From `Lab-3/Section_3_ELK`:

```bash
docker compose up -d
docker compose ps
```

**Prometheus & Grafana**

From `Lab-3/Section_5_Prometheus_Grafana`:

```bash
docker compose up -d
docker compose ps
```

**Feature Flags & Testing**

From `Lab-3/Section_6_FeatureFlags_Testing`:

```bash
pip install -r requirements.txt
python app.py
pytest
```

For the DevSecOps section, configure the Jenkins pipeline using the `Jenkinsfile` provided in its section folder.

### 4. Lab 4: Advanced Deployment & Operations

Lab 4 is organized into seven sections. Each section folder contains its implementation files and/or supporting report.

**Section 1: Disaster Recovery**

Review `Lab-4/Section1_DR/` for the application, backup archive, and restored application files. The exercise demonstrates backup, restoration, and failover.

**Section 2: Automated Testing & CI/CD**

From `Lab-4/Section2_CICD`:

```powershell
python -m venv venv
.\venv\Scripts\Activate.ps1
pip install pytest
pytest -v
```

The folder also contains a `Jenkinsfile` for the Jenkins pipeline exercise.

**Section 3: Blue-Green Deployment**

Review `Lab-4/Section3_BlueGreen/` for the Blue and Green application content and NGINX router configuration. The exercise switches the router between the two application versions.

**Section 4: GitOps**

With Git and a configured Kubernetes context, run these commands from the repository root:

```powershell
git checkout -- Lab-4/Section4_GitOps/manifests/deployment.yaml
kubectl apply -f Lab-4/Section4_GitOps/manifests/deployment.yaml
```

This restores the tracked manifest from the main repository and applies it to Kubernetes. It demonstrates manually triggered reconciliation, not a continuously running GitOps controller.

**Section 5: Advanced Deployment Strategies**

Read `Lab-4/Section5_Report/Section5_Advanced_Deployment_Strategies.md` for the comparison of deployment strategies.

**Section 6: Kubernetes Secret Management**

From `Lab-4/Section6_Secrets`, with a configured Kubernetes context:

```powershell
kubectl apply -f secret.yaml
kubectl apply -f secret-pod.yaml
kubectl get pods
```

The included Secret is for demonstration. Do not store real passwords, API keys, or production credentials in a public repository.

**Section 7: Canary Deployment**

From `Lab-4/Section7_Canary`, with a configured Kubernetes context:

```powershell
kubectl apply -f stable-deployment.yaml
kubectl apply -f canary-deployment.yaml
kubectl apply -f canary-service.yaml

kubectl get deployments
kubectl get pods
kubectl get services
```

Review the section report for the traffic testing and canary promotion exercise.

## Key Learning Outcomes

- Version control and Git-based workflows.
- CI/CD pipeline creation and automated testing.
- Docker containerization and Kubernetes orchestration.
- Infrastructure as Code and configuration management.
- Centralized logging and application monitoring.
- DevSecOps integration and security scanning.
- Disaster recovery, backup, restoration, and failover concepts.
- Blue-Green and Canary deployment practices.
- Git-based configuration management and manual reconciliation.
- Kubernetes Secret usage and deployment strategy comparison.
- Practical implementation, verification, and documentation of DevOps workflows.

---

**Repository:** [DevOps-Labs on GitHub](https://github.com/vishusehgal79/DevOps-Labs)
