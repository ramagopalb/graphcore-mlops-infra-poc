# MLOps Infrastructure POC

A proof-of-concept demonstrating MLOps infrastructure patterns for AI/ML teams, featuring Kubernetes orchestration, Terraform IaC, GitHub Actions CI/CD, and Prometheus-based observability.

## Architecture

```
┌─────────────────────────────────────────────────┐
│                 GitHub Actions CI/CD             │
│  (lint → test → build → deploy → smoke-test)    │
└──────────────┬──────────────────────┬────────────┘
               │                      │
    ┌──────────▼──────────┐  ┌───────▼────────────┐
    │   Terraform IaC     │  │  Docker Registry    │
    │  (AWS EKS + VPC)    │  │  (Container Images) │
    └──────────┬──────────┘  └───────┬────────────┘
               │                      │
    ┌──────────▼──────────────────────▼────────────┐
    │              Kubernetes Cluster               │
    │  ┌─────────────┐  ┌─────────────────────┐    │
    │  │ ML Pipeline  │  │   Monitoring Stack  │    │
    │  │ Orchestrator │  │  Prometheus+Grafana │    │
    │  └─────────────┘  └─────────────────────┘    │
    └──────────────────────────────────────────────┘
```

## Components

| Component | Purpose | Technology |
|-----------|---------|------------|
| Infrastructure | Cloud resource provisioning | Terraform (AWS EKS, VPC, IAM) |
| Orchestration | Container management | Kubernetes, Helm |
| CI/CD | Automated build/test/deploy | GitHub Actions |
| ML Pipeline | Model training workflows | Python, Ray-style patterns |
| Monitoring | Observability & alerting | Prometheus, Grafana |
| Scripts | Operational automation | Python, Bash |

## Quick Start

```bash
# Install dependencies
pip install -r requirements.txt

# Run all tests
pytest tests/ -v

# Validate Terraform
cd terraform && terraform init && terraform validate

# Apply Kubernetes manifests
kubectl apply -k k8s/base/
```

## Testing

```bash
# Unit tests (fast, no infrastructure needed)
pytest tests/unit/ -v

# Integration tests (validates component interactions)
pytest tests/integration/ -v

# All tests with coverage
pytest tests/ -v --tb=short
```

## Project Structure

```
graphcore-mlops-infra-poc/
├── .github/workflows/     # CI/CD pipeline definitions
├── terraform/             # Infrastructure as Code (AWS)
├── k8s/                   # Kubernetes manifests
│   ├── base/              # Core workloads
│   └── monitoring/        # Prometheus + Grafana
├── ml_pipeline/           # ML pipeline orchestration
├── scripts/               # Operational automation
├── tests/                 # Test suite (20+ tests)
│   ├── unit/              # Unit tests
│   └── integration/       # Integration tests
└── requirements.txt       # Python dependencies
```

## Author

Ram Gopal Reddy Basireddy
