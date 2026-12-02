# Project Setup Guide

This guide explains the requirements and steps for running the Hotel
Booking Management System (MERN) locally. It also separates local
application setup from optional DevOps and cloud components.

## 1. Project overview

The repository contains a MERN hotel-booking application and DevOps
configuration used to build, package, deploy, and monitor it.

Main technologies: - Frontend: React - Backend: Node.js and Express -
Database: MongoDB - Containers: Docker and Docker Compose - CI/CD:
Jenkins - Container registry: AWS Elastic Container Registry (ECR) -
Orchestration: Kubernetes - Infrastructure as Code: Terraform -
Monitoring: Prometheus and Grafana

## 2. Requirements for running locally

Install: - **Git** --- to clone the repository. - **Docker Desktop**
(Windows/macOS) or **Docker Engine and Docker Compose** (Linux). -
**Internet access** --- to download dependencies and container images. -
**MongoDB access** --- use the MongoDB service defined in the Compose
file, or configure an external MongoDB database.

If running without Docker, install a Node.js LTS version supported by
the project and npm.

## 3. Get the code

Fork the repository on GitHub, then clone your fork:

``` bash
git clone <YOUR_FORK_URL>
cd <REPOSITORY_FOLDER>
```

Or clone the original repository:

``` bash
git clone https://github.com/rohitmitte/Hotel-Booking-Management-System--React-MERN-FullStack.git
cd Hotel-Booking-Management-System--React-MERN-FullStack
```

## 4. Configure environment variables

Before starting: 1. Read the main README and inspect the frontend and
backend folders for `.env.example`, sample environment files, and
environment-variable references. 2. Create the required local `.env`
files in the locations expected by the application. 3. Supply your own
values for required settings, such as the MongoDB connection string and
JWT secret, plus third-party credentials used by enabled features (for
example, Cloudinary or Stripe, if applicable). 4. Check the Docker
Compose file to see which variables or environment files are passed to
each service.

**Security:** Never commit real `.env` files, passwords, API keys,
tokens, private keys, or cloud credentials. Use placeholder values in
example files. Variable names must match the actual application code;
confirm them in the repository rather than guessing.

## 5. Run with Docker Compose

From the repository root, where the Docker Compose file is located, run:

``` bash
docker compose up --build
```

Wait for the configured services to start. Check the terminal for build
errors, missing variables, database connection failures, or failed
health checks.

Open the frontend using the host port published in the Compose file. Do
not assume a port number; check the Compose port mappings.

Useful checks:

``` bash
docker compose ps
docker compose logs
```

Stop the services:

``` bash
docker compose down
```

To also remove Compose-managed volumes (which may delete local database
data):

``` bash
docker compose down --volumes
```

Only use the last command if you are sure you no longer need that data.

## 6. Run without Docker (optional)

1.  Install the Node.js version supported by the project.
2.  In the backend directory, install dependencies using the package
    lock file, configure the backend environment variables, and run the
    start script listed in its `package.json`.
3.  In a separate terminal, do the equivalent in the frontend directory.
4.  Confirm the backend can connect to MongoDB and the frontend uses the
    correct backend URL.

Use the actual scripts in each `package.json`; script names can differ.

## 7. Additional requirements for DevOps components

These tools are **not required just to run the application locally**.
They are needed only to reproduce the corresponding workflows.

  -----------------------------------------------------------------------
  Component                           Additional requirements
  ----------------------------------- -----------------------------------
  Jenkins CI/CD                       Running Jenkins server, required
                                      plugins, configured credentials,
                                      and repository access

  AWS ECR                             AWS account, IAM identity with
                                      suitable ECR permissions, and an
                                      ECR repository

  AWS deployment                      Your own AWS resources, IAM
                                      permissions, network configuration,
                                      and compute resources

  Kubernetes                          Kubernetes cluster and `kubectl`; a
                                      local cluster such as Minikube can
                                      be used for practice if compatible
                                      with the manifests

  Terraform                           Terraform CLI, provider
                                      configuration, and credentials for
                                      the target cloud account

  Prometheus and Grafana              Running monitoring services and the
                                      project's scrape and dashboard
                                      configuration
  -----------------------------------------------------------------------

The original author's EC2 instance, Jenkins server, IAM roles, ECR
repositories, credentials, and cloud resources are **not included** when
someone forks this repository. Each person must configure their own
accounts, resources, and credentials.

## 8. Suggested setup order

1.  Fork or clone the repository.
2.  Read the main README and this guide.
3.  Install Git and Docker.
4.  Configure the required environment variables.
5.  Start the application with Docker Compose.
6.  Confirm the frontend loads and the backend connects to MongoDB.
7.  Set up Jenkins and its credentials if reproducing CI/CD.
8.  Configure your own AWS ECR and cloud resources if reproducing AWS
    deployment.
9.  Set up Kubernetes and apply the deployment configuration if
    reproducing the Kubernetes workflow.
10. Configure Prometheus and Grafana if reproducing monitoring.

## 9. Troubleshooting

-   **Docker command not found:** Install Docker and confirm its service
    is running.
-   **Port already in use:** Check Compose host-port mappings and stop
    the conflicting process or change the mapping.
-   **Database connection fails:** Check the MongoDB URI, database
    availability, network access, and credentials.
-   **Frontend cannot reach backend:** Check the frontend API URL and
    backend port/network configuration.
-   **Container exits:** Run `docker compose ps` and
    `docker compose logs`.
-   **AWS or Jenkins pipeline fails:** Check your own credentials,
    permissions, Jenkins plugins/tools, repository access, and resource
    names.

## 10. Before sharing your fork

-   Confirm no real secrets or credentials are committed.
-   Keep `.env` files out of Git.
-   Provide safe example environment files if required.
-   Test the Docker Compose instructions from a clean clone.
-   Update this guide if environment-variable names, service names, or
    port mappings change.

------------------------------------------------------------------------

**Scope note:** This guide describes the setup approach and technologies
used in the project. Exact environment-variable names, startup scripts,
service names, and published ports must be verified against the current
repository files. Cloud deployments require each user to configure their
own accounts and resources.
