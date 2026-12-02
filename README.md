
# Hotel Booking Application — DevOps Project

A MERN stack hotel booking application integrated with an end-to-end DevOps workflow using Docker, Docker Compose, Jenkins, AWS, Terraform, Kubernetes, Prometheus and Grafana.

## Project Overview

This project demonstrates application containerization, CI/CD automation, cloud deployment, infrastructure as code, container orchestration and monitoring.

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[Jenkins CI/CD Pipeline]
    C --> D[Build Frontend and Backend Docker Images]
    D --> E[Amazon ECR]
    E --> F[Docker Compose Deployment on EC2]
    E --> G[Kubernetes Deployment on Minikube]
    F --> H[Application Health Check]
    G --> I[Prometheus]
    I --> J[Grafana]
    K[Terraform] --> L[AWS Infrastructure]
```

## DevOps Workflow

1. Application source code is maintained in GitHub.
2. Jenkins checks out the repository.
3. Jenkins builds separate frontend and backend Docker images.
4. Docker images are tagged using Jenkins build numbers.
5. Images are pushed to Amazon ECR.
6. Docker Compose deploys the application containers on EC2.
7. Application health is verified through the backend health-check endpoint.
8. Kubernetes deployments are updated with the latest Docker images.
9. Kubernetes rollout status is verified.
10. Prometheus and Grafana are used for monitoring.

## Project Highlights

- Containerized the MERN application using separate frontend and backend Dockerfiles.
- Implemented multi-container deployment using Docker Compose.
- Created an automated Jenkins CI/CD pipeline.
- Integrated Jenkins with GitHub and Amazon ECR.
- Automated Docker image building, tagging and pushing.
- Deployed application containers on AWS EC2.
- Implemented application health checks to verify backend and database connectivity.
- Deployed frontend and backend workloads using Kubernetes Deployments and Services.
- Used Terraform templates for AWS infrastructure provisioning.
- Configured Prometheus and Grafana for monitoring.
- Practised Kubernetes deployment management and rollout verification using Minikube.

## Project Structure

```text
.
├── hotel-booking-frontend/   # React frontend and Docker configuration
├── hotel-booking-backend/    # Node.js backend and Docker configuration
├── shared/                   # Shared application code
├── e2e-tests/                # End-to-end tests
├── data/                     # Application data and images
├── terraform/                # Terraform configuration templates
├── k8s/                      # Kubernetes deployment templates
├── Jenkinsfile               # CI/CD pipeline template
├── docker-compose.yml        # Docker Compose deployment template
├── README.md                 # DevOps project documentation
└── README-Application.md     # Original application documentation

## Technologies

| Technology | Purpose |
|---|---|
| React | Frontend application |
| Node.js and Express | Backend application |
| MongoDB | Application database |
| Git and GitHub | Source code management |
| Linux | Server administration |
| Docker | Containerization |
| Docker Compose | Multi-container deployment |
| Jenkins | CI/CD automation |
| AWS EC2 | Cloud compute |
| AWS ECR | Docker image registry |
| IAM | AWS access management |
| Terraform | Infrastructure as Code |
| Kubernetes | Container orchestration |
| Minikube | Local Kubernetes environment |
| Prometheus | Metrics monitoring |
| Grafana | Monitoring dashboards |

## Docker and Docker Compose

- Separate Docker images for frontend and backend.
- Docker Compose manages application containers and configuration.
- Nginx serves the frontend and handles API reverse proxying.
- Environment variables are used for application configuration.

## Jenkins CI/CD Pipeline

The Jenkins pipeline includes the following stages:

- Source code checkout from GitHub.
- Build frontend and backend Docker images.
- Authenticate with Amazon ECR.
- Push Docker images to Amazon ECR.
- Deploy application using Docker Compose.
- Verify application health using an API endpoint.
- Update Kubernetes backend deployment.
- Update Kubernetes frontend deployment.
- Verify Kubernetes rollout status.

### Pipeline Verification

The Jenkins pipeline was successfully executed in Build #11.

Verified results included:

- Frontend and backend Docker images built successfully.
- Images pushed successfully to Amazon ECR.
- Docker Compose containers recreated and started.
- Backend health check returned a healthy status with database connectivity.
- Kubernetes backend and frontend deployments rolled out successfully.

**Note:** The committed Jenkinsfile is a sanitized portfolio template. Environment-specific values and paths must be configured before execution. Build #11 was executed using an earlier configured version of the pipeline.

## AWS and Terraform

AWS services used in the project:

- Amazon EC2
- Amazon Elastic Container Registry (ECR)
- AWS IAM
- VPC and networking components

Terraform configuration templates are included for:

- AWS networking resources.
- EC2 infrastructure.
- ECR repository.
- Terraform state bucket bootstrap configuration.

The Terraform files are sanitized portfolio templates and require environment-specific inputs and review before execution.

## Kubernetes

Kubernetes is used to manage frontend and backend application deployments.

Implemented:

- Kubernetes Deployments.
- Kubernetes Services.
- Container image updates.
- Deployment rollout verification.
- Minikube-based Kubernetes practice.

The committed Kubernetes manifests use placeholder image references and must be configured for the target environment before deployment.

## Monitoring

Prometheus and Grafana were configured as part of the monitoring setup.

Monitoring activities included:

- Prometheus target health verification.
- PromQL queries.
- CPU usage monitoring.
- Filesystem usage monitoring.
- Alertmanager verification.
- Grafana monitoring and visualization.

## Application Documentation

The original MERN application documentation is preserved in [README-Application.md](README-Application.md).

## Disclaimer

This repository is maintained as a learning and portfolio project.

Configuration files containing environment-specific values have been sanitized or replaced with placeholders.

Review and configure all infrastructure and deployment templates before using them in another environment.
