<div align="center">

# ☁️ CloudForge

### Cloud-Native DevSecOps & Incident Intelligence Platform

**Secure software delivery. Reliable infrastructure. Intelligent operations.**

![CI](https://github.com/Sirisha654/Cloudforge/actions/workflows/ci.yml/badge.svg)
![Python](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?logo=kubernetes&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900)

[Architecture](#architecture) ·
[Engineering Capabilities](#engineering-capabilities) ·
[Security](#security-and-reliability) ·
[Getting Started](#getting-started)

</div>

---

## Overview

CloudForge is a cloud-native engineering platform built around
a simulated e-commerce checkout service.

The project explores how modern DevOps teams securely deliver
software, provision infrastructure, maintain application
reliability and investigate operational failures.

It brings together automated software delivery, container
security, Kubernetes orchestration and AWS infrastructure
automation in a reproducible engineering environment.

> **Project status:** Active development. Secure CI and local
> Kubernetes operations have been validated. AWS deployment,
> observability and AI-assisted investigation are being developed.

## The Engineering Problem

Deploying an application is only one part of operating it.

Engineering teams must also ensure that software releases
are tested, vulnerabilities are detected, infrastructure
is reproducible and failures can be diagnosed quickly.

CloudForge addresses these challenges through automated
delivery pipelines, declarative infrastructure and
controlled reliability experiments.

## Architecture

### Secure Software Delivery

```mermaid
flowchart LR
    A[Developer] --> B[GitHub]
    B --> C[GitHub Actions]
    C --> D[pytest]
    D --> E[Docker Build]
    E --> F[Trivy Scan]
    F --> G{Security Gate}
    G -->|Pass| H[GHCR]
    G -->|Fail| I[Release Blocked]
    F --> J[Security Report]
```

Only successful pushes to the main branch are eligible
for container publication.

The pipeline transfers the scanned image between jobs
and publishes it using a Git commit SHA as its version tag.

### Runtime and Cloud Infrastructure

```mermaid
flowchart TD
    A[Local k3d Cluster] --> B[Checkout API]
    B --> C[Replica 1]
    B --> D[Replica 2]
    C --> E[Application Metrics]
    D --> E

    F[Terraform] --> G[AWS VPC]
    G --> H[Subnet and Routing]
    H -. Planned .-> I[EC2 and K3s]
    I -. Planned .-> J[CloudForge Services]
    J -. Planned .-> K[Prometheus and Grafana]
    J -. Planned .-> L[Loki]
    K -. Planned .-> M[Incident Intelligence]
    L -. Planned .-> M
```

Local Kubernetes deployment and self-healing have been
validated. The AWS network configuration and Terraform
execution plan have also been validated.

Cloud runtime and observability integrations remain
under development.

## Engineering Capabilities

| Capability | Implementation |
|---|---|
| Continuous Integration | GitHub Actions with automated tests |
| Container Engineering | Alpine-based Docker runtime |
| DevSecOps | Trivy vulnerability quality gates |
| Release Automation | Commit-versioned images in GHCR |
| Container Orchestration | Kubernetes Deployments and Services |
| Application Reliability | Health probes and automatic pod replacement |
| Infrastructure as Code | Terraform-based AWS networking |
| Cloud Security | IAM and temporary AWS credentials |
| Observability | Prometheus-compatible application metrics |

## Security and Reliability

CloudForge uses several safeguards throughout the software
delivery lifecycle:

- Non-root container execution.
- Automated testing before image publication.
- HIGH and CRITICAL vulnerability blocking using Trivy.
- Security scan reports retained as workflow artifacts.
- Verification of proposed changes through pull requests.
- Commit-based container versioning for release traceability.
- Separate registry publishing permissions.
- Kubernetes liveness and readiness probes.
- CPU and memory resource requests and limits.

AWS authentication uses temporary credentials rather than
hardcoded access keys.

Terraform state and execution plans are excluded from
version control.

## Engineering Results

The following capabilities have been demonstrated:

| Validation | Result |
|---|---|
| Automated API tests | 4 tests passed |
| Container build | Successful |
| Local Kubernetes deployment | 2 application replicas |
| Kubernetes self-healing | Deleted pod automatically replaced |
| Security remediation | Alpine runtime evaluated and integrated |
| Secure container publishing | GitHub Actions and GHCR successful |
| AWS authentication | IAM identity verified |
| Terraform connectivity | Successfully validated |
| AWS network plan | 5 resources planned |

### Security Remediation

The container security pipeline initially rejected the
application image because of vulnerabilities found by Trivy.

The runtime was evaluated and migrated from Debian slim
to Alpine through a dedicated feature branch and
pull request.

The revised container passed the configured security gate.

This demonstrated vulnerability investigation, runtime
hardening and automated release validation.

## Application Interface

The Checkout API provides a lightweight workload for
testing deployment, monitoring and failure scenarios.

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/` | Application status |
| GET | `/healthz` | Liveness probe |
| GET | `/readyz` | Readiness probe |
| GET | `/checkout` | Simulated checkout |
| GET | `/metrics` | Prometheus metrics |

Application failures can be simulated by enabling the
`SIMULATE_FAILURE` environment variable.

This allows controlled HTTP 500 incidents to be generated
without introducing failures into real customer systems.

## Repository Structure

```text
cloudforge/
├── .github/
│   └── workflows/
│       └── ci.yml
├── apps/
│   └── checkout-api/
├── infrastructure/
│   └── terraform/
│       └── aws/
├── kubernetes/
│   └── base/
├── tests/
├── requirements-dev.txt
└── README.md
```

The infrastructure configuration is being developed
incrementally.

## Getting Started

### Clone the repository

```bash
git clone git@github.com:Sirisha654/Cloudforge.git
cd Cloudforge
```

Repository access and SSH authentication are required.

### Run the tests

```bash
python3 -m venv .venv
source .venv/bin/activate

pip install -r requirements-dev.txt

python -m pytest -v
```

### Run the application

```bash
docker build -t cloudforge-checkout:demo ./apps/checkout-api

docker run --rm -p 127.0.0.1:8000:8000 \
  cloudforge-checkout:demo
```

Access the application:

```bash
curl http://localhost:8000/healthz
curl http://localhost:8000/checkout
curl http://localhost:8000/metrics
```

### Validate Infrastructure

Requires Terraform, AWS CLI and an authorized AWS
profile named `cloudforge`.

```bash
cd infrastructure/terraform/aws

terraform init
terraform fmt -check
terraform validate
terraform plan
```

Review the execution plan, permissions and estimated
costs before provisioning any resources.

## Incident Intelligence

CloudForge is being extended into an operations platform
that correlates application metrics, centralized logs,
Kubernetes events and deployment information.

The intended incident workflow is:

```mermaid
flowchart LR
    A[Service Failure] --> B[Collect Evidence]
    B --> C[Correlate Logs and Metrics]
    C --> D[AI-Assisted Analysis]
    D --> E[Suggested Remediation]
    E --> F[Engineer Validation]
```

AI-assisted investigation will provide diagnostic
hypotheses rather than perform uncontrolled infrastructure
changes.

## Limitations

CloudForge is a production-style engineering lab,
not a live commercial production environment.

The current cloud design prioritizes cost efficiency
and reproducibility over multi-zone high availability.

Cloud deployment, centralized observability, database
recovery, automated rollbacks and AI-assisted
investigation are under active development.

---

<div align="center">

**CloudForge**

Build securely. Deploy reliably. Investigate intelligently.

</div>
