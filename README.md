# CloudForge

### Cloud-Native DevSecOps & Intelligent Incident Management Platform

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?logo=kubernetes&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?logo=githubactions&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-FF9900)
![Status](https://img.shields.io/badge/Status-Active_Development-blue)

## Project Overview

CloudForge is an end-to-end DevOps engineering project designed
to demonstrate the software delivery and operational lifecycle
of a cloud-native e-commerce application.

The platform integrates automated testing, containerization,
security scanning, Kubernetes orchestration, secure image
publishing, cloud infrastructure provisioning and observability.

Its long-term objective is to provide a unified operations
platform with AI-assisted incident investigation.

This project focuses on practical infrastructure automation,
application reliability, security and operational troubleshooting.

## Business Use Case

An e-commerce application must remain reliable while handling
customer checkout requests and frequent software releases.

CloudForge simulates this environment using a Checkout API and
demonstrates how DevOps engineers can:

- Automate application testing and container builds.
- Detect container security vulnerabilities.
- Prevent vulnerable images from being released.
- Deploy and manage applications using Kubernetes.
- Recover automatically from pod failures.
- Provision reproducible AWS infrastructure.
- Monitor application health and performance.
- Investigate incidents using operational evidence.

## Current Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Automated Testing - pytest]
    D --> E[Docker Image Build]
    E --> F[Trivy Security Scan]
    F --> G{Security Policy Passed?}
    G -->|Yes| H[GitHub Container Registry]
    G -->|No| I[Block Release]
    F --> J[Security Report Artifact]
    K[Local Docker Image] --> L[Local Kubernetes - k3d]
    L --> M[Checkout API - 2 Replicas]
    M --> N[Prometheus Metrics Endpoint]
```

The CI pipeline publishes successfully tested and scanned
container images to GHCR. Local Kubernetes has been validated
using a locally available image.

Registry-based cloud deployment is under development.

## Target Cloud Architecture

```mermaid
flowchart TD
    A[GitHub Actions] --> B[GHCR]
    C[Terraform] --> D[AWS VPC and EC2]
    E[Ansible] --> F[K3s Kubernetes]
    D --> F
    B --> F
    G[Helm and Argo CD] --> F
    F --> H[Checkout and Microservices]
    H --> I[PostgreSQL]
    H --> J[Prometheus]
    H --> K[Loki and Alloy]
    J --> L[Grafana]
    K --> L
    I --> M[Amazon S3 Backups]
    J --> N[Incident Investigation]
    K --> N
    F --> N
    N --> O[AI-Assisted Analysis]
    O --> P[CloudForge Operations Dashboard]
```

This diagram represents the intended architecture.
Components marked as planned have not yet been validated.

## Technology Stack

| Technology | Purpose | Status |
|---|---|---|
| Python and FastAPI | Application development | Implemented |
| pytest | Automated testing | Verified |
| Docker | Containerization | Verified |
| Kubernetes and k3d | Container orchestration | Verified |
| Git and GitHub | Version control | Implemented |
| GitHub Actions | Continuous Integration | Verified |
| Trivy | Container vulnerability scanning | Verified |
| GHCR | Container image registry | Publishing verified |
| AWS IAM and CLI | Secure cloud access | Verified |
| Terraform | Infrastructure as Code | In progress |
| Amazon VPC and EC2 | Cloud infrastructure | In progress |
| Ansible | Configuration management | Planned |
| Helm | Kubernetes packaging | Planned |
| Argo CD | GitOps deployment | Planned |
| Prometheus and Grafana | Monitoring | Planned |
| Loki and Alloy | Centralized logging | Planned |
| PostgreSQL and S3 | Database and backup recovery | Planned |
| Amazon Bedrock | AI incident investigation | Planned |

## Application Features

The CloudForge Checkout API exposes the following endpoints:

| Endpoint | Purpose |
|---|---|
| GET / | Application status |
| GET /healthz | Liveness check |
| GET /readyz | Readiness check |
| GET /checkout | Simulated checkout processing |
| GET /metrics | Prometheus-compatible metrics |

The application supports controlled failure simulation through:

```bash
SIMULATE_FAILURE=true
```

When enabled, the checkout endpoint returns HTTP 500 and records
failed checkout requests in its application metrics.

## CI and DevSecOps Pipeline

The GitHub Actions pipeline performs:

1. Source code checkout.
2. Python dependency installation.
3. Automated pytest testing.
4. Docker image build.
5. Trivy vulnerability scanning.
6. Security report artifact generation.
7. Transfer of the scanned image between CI jobs.
8. Image publishing to GitHub Container Registry.

Container publishing is restricted to successful pushes
to the main branch.

Images are tagged using Git commit SHAs to improve
release traceability and support future rollbacks.

## Security Practices

- Non-root Docker application user.
- HIGH and CRITICAL vulnerability quality gates.
- Alpine-based container runtime.
- Separate CI publishing job with package write permissions.
- Temporary AWS authentication credentials.
- Git-ignored Terraform state and plan files.
- No hardcoded AWS credentials in source control.

## Kubernetes Reliability

The local Kubernetes environment includes:

- Two application replicas.
- Liveness and readiness probes.
- CPU and memory resource requests and limits.
- ClusterIP Service.
- Prometheus-compatible application metrics.

Kubernetes self-healing was demonstrated by deleting an
application pod and observing its automatic replacement.

## Infrastructure as Code

AWS infrastructure is being developed using Terraform.

The initial networking configuration includes:

- Virtual Private Cloud.
- Public subnet.
- Internet Gateway.
- Route Table.
- Subnet and Route Table association.
- Resource tagging and Terraform outputs.

Terraform authentication, initialization, validation and
network planning have been successfully verified.

The initial cloud environment will be a cost-conscious,
single-node Kubernetes lab rather than a highly available
production cluster.

## Repository Structure

```text
cloudforge/
├── .github/
│   └── workflows/
│       └── ci.yml
├── apps/
│   └── checkout-api/
│       ├── main.py
│       ├── requirements.txt
│       ├── Dockerfile
│       └── .dockerignore
├── tests/
│   └── test_checkout.py
├── kubernetes/
│   └── base/
│       ├── deployment.yaml
│       └── service.yaml
├── infrastructure/
│   └── terraform/
│       └── aws/
│           ├── versions.tf
│           ├── providers.tf
│           ├── identity.tf
│           ├── network.tf
│           └── outputs.tf
├── requirements-dev.txt
├── .gitignore
└── README.md
```

The infrastructure directory is being developed incrementally.

## Getting Started

### Clone the repository

```bash
git clone git@github.com:Sirisha654/Cloudforge.git
cd Cloudforge
```

Repository access and GitHub SSH authentication are required.

### Create a Python virtual environment

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements-dev.txt
```

### Run automated tests

```bash
python -m pytest -v
```

### Build and run the container

```bash
docker build -t cloudforge-checkout:demo ./apps/checkout-api

docker run --rm -p 127.0.0.1:8000:8000 \
  cloudforge-checkout:demo
```

From another terminal:

```bash
curl http://localhost:8000/
curl http://localhost:8000/healthz
curl http://localhost:8000/checkout
curl http://localhost:8000/metrics
```

### Validate AWS infrastructure

Requires Terraform, AWS CLI and an authorized AWS profile
named cloudforge.

```bash
cd infrastructure/terraform/aws
terraform init
terraform fmt -check
terraform validate
terraform plan
```

Review all proposed changes and estimated costs before applying.
Do not provision infrastructure without authorized AWS access.

## Incident Investigation Roadmap

CloudForge will progressively introduce the following
controlled failure scenarios:

| Incident | Intended demonstration |
|---|---|
| Pod failure | Kubernetes self-healing |
| High CPU utilization | Horizontal Pod Autoscaling |
| Failed application release | Deployment rollback |
| Application HTTP 500 errors | Metrics and log correlation |
| Database connection failure | Dependency troubleshooting |
| Database data loss | Backup and restoration |
| ImagePullBackOff | Container registry troubleshooting |

The planned AI incident investigation service will collect
sanitized logs, metrics and Kubernetes events to generate
evidence-based hypotheses and recommended troubleshooting steps.

AI recommendations will require human validation before
remediation is performed.

## Project Roadmap

- [x] Develop Checkout API
- [x] Containerize application
- [x] Implement automated tests
- [x] Deploy to local Kubernetes
- [x] Demonstrate Kubernetes self-healing
- [x] Implement GitHub Actions CI
- [x] Integrate Trivy security scanning
- [x] Publish container images to GHCR
- [x] Configure secure AWS authentication
- [x] Validate Terraform connectivity and network plan
- [ ] Provision and verify AWS networking
- [ ] Deploy EC2 infrastructure using Terraform
- [ ] Configure K3s using Ansible
- [ ] Implement Helm and GitOps with Argo CD
- [ ] Expand into microservices with PostgreSQL
- [ ] Implement Prometheus and Grafana monitoring
- [ ] Implement Loki centralized logging
- [ ] Configure alerts and service-level objectives
- [ ] Demonstrate autoscaling and rollback
- [ ] Implement database backup and restoration
- [ ] Integrate AI-assisted incident investigation
- [ ] Build an integrated operations dashboard

## Project Objective

CloudForge is a hands-on portfolio project that demonstrates
practical DevOps, DevSecOps, cloud infrastructure automation,
Kubernetes administration and site reliability engineering skills.

It is an educational, production-style environment using
simulated application workloads rather than real customer data.

## Author

**Sirisha R**

Associate DevOps Engineer

B.E. Computer Science and Engineering — AI & ML

[GitHub Profile](https://github.com/Sirisha654)

---
CloudForge — Build securely. Deploy reliably. Investigate intelligently.
