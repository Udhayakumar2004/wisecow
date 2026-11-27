# Wisecow – Dockerized Kubernetes Application
[![Wisecow Docker CI](https://github.com/Udhayakumar2004/wisecow/actions/workflows/docker-build.yml/badge.svg)](https://github.com/Udhayakumar2004/wisecow/actions/workflows/docker-build.yml)
A containerized Wisecow application deployed on Kubernetes using Minikube, with NGINX Ingress and HTTPS/TLS.

## Project Overview

Wisecow generates random fortune messages and displays them using ASCII cow art through a web interface.

## Technology Stack

- Ubuntu 24.04
- Bash Scripting
- Docker
- Kubernetes
- Minikube
- NGINX Ingress Controller
- TLS / HTTPS
- Git and GitHub

## Architecture

```mermaid
flowchart TD
    A[User Browser] -->|HTTPS| B[NGINX Ingress]
    B --> C[Kubernetes Service]
    C --> D[Pod 1]
    C --> E[Pod 2]
    D --> F[Wisecow Application]
    E --> F
    F --> G[Fortune and Cowsay]
```

## Project Features

- Dockerized application using Ubuntu 24.04.
- Kubernetes Deployment with two replicas.
- Kubernetes NodePort Service.
- NGINX Ingress configuration.
- HTTPS access using TLS certificates.
- Random fortune messages using Fortune and Cowsay.
- Non-root container execution.

## Deployment Verification

| Component | Result |
|---|---|
| Docker image | Built successfully |
| Kubernetes Pods | 2/2 Running |
| Deployment | 2/2 Available |
| Kubernetes Service | Working |
| NGINX Ingress | Configured |
| HTTP | 200 OK |
| HTTPS | Successful |

## Security

- Application runs as a non-root user.
- TLS private key is excluded using .gitignore.
- Self-signed certificates are used for local testing.

## Author

Udhaya Kumar R

B.Tech – Information Technology