# Hotel Booking Application — DevOps Project

A MERN hotel booking application integrated with a DevOps workflow covering Docker, Docker Compose, Jenkins CI/CD, AWS ECR, Terraform, Kubernetes, Prometheus and Grafana.

## Architecture

- **Application:** React frontend and Node.js/Express backend
- **Containerization:** Docker and Docker Compose
- **CI/CD:** Jenkins pipeline
- **Container registry:** Amazon ECR
- **Infrastructure as Code:** Terraform
- **Orchestration:** Kubernetes (Minikube for practice)
- **Monitoring:** Prometheus and Grafana

## DevOps Workflow

1. Code is maintained in GitHub.
2. Jenkins checks out the repository.
3. Jenkins builds Docker images for the frontend and backend.
4. Docker images are tagged with the Jenkins build number.
5. Images are pushed to Amazon ECR.
6. Docker Compose is used for application deployment.
7. Kubernetes deployments are updated as part of the pipeline.
8. Prometheus and Grafana are used for monitoring.

## Project Structure

```text
.
├── hotel-booking-frontend/   # React frontend and Docker configuration
├── hotel-booking-backend/   # Node.js backend and Docker configuration
├── shared/                  # Shared application code
├── e2e-tests/               # End-to-end tests
├── data/                    # Application data and images
├── terraform/                # Terraform configuration templates
├── k8s/                     # Kubernetes deployment templates
├── Jenkinsfile               # CI/CD pipeline template
├── docker-compose.yml        # Docker Compose deployment template
└── README.md                 # DevOps project overview


flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[Jenkins CI/CD Pipeline]
    C --> D[Build Frontend and Backend Docker Images]
    D --> E[Amazon ECR]

    E --> F[Docker Compose Deployment]
    E --> G[Kubernetes Deployment - Minikube]

    H[Terraform] --> I[AWS Infrastructure]

    G --> J[Prometheus]
    J --> K[Grafana]

    F --> L[Application Health Check]
    G --> L


## Technologies

| Technology | Purpose |
|---|---|
| Git & GitHub | Source code management |
| Docker | Containerization |
| Docker Compose | Multi-container deployment |
| Jenkins | CI/CD automation |
| AWS ECR | Docker image registry |
| Terraform | Infrastructure as Code |
| Kubernetes | Container orchestration |
| Prometheus | Metrics monitoring |
| Grafana | Monitoring dashboards |
| Linux | Server administration |

## Docker

The application uses separate Docker images for the frontend and backend.

Docker Compose is used to manage application containers and configuration.

## CI/CD

The Jenkins pipeline template contains stages for:

- Checkout
- Build Docker images
- Push images to Amazon ECR
- Deployment using Docker Compose
- Health check
- Kubernetes deployment updates

The Jenkinsfile is a sanitized template and requires environment-specific configuration before execution.

## Infrastructure as Code

Terraform configuration templates are included for AWS infrastructure components such as:

- EC2
- Networking
- ECR
- Terraform state bucket bootstrap

The Terraform files are sanitized portfolio templates and require environment-specific inputs and review before use.

## Kubernetes

Kubernetes manifests are included for frontend and backend Deployments and Services.

The manifests use placeholder image references and must be configured for the target environment before deployment.

## Monitoring

Prometheus and Grafana were used as part of the project's monitoring practice.

## Disclaimer

This repository is maintained as a learning and portfolio project. Configuration files containing environment-specific values have been sanitized or replaced with placeholders.

Do not execute infrastructure or deployment templates without reviewing and configuring them for your own environment.

## Application Documentation

The original application README is preserved in `README-Application.md`.
