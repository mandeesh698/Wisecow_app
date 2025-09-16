# Wisecow Application

## Overview
This repository contains all the necessary files to containerize, deploy, and manage the Wisecow application using Kubernetes with TLS and a CI/CD pipeline.

## Structure
- Dockerfile
- Kubernetes manifests (deployment, service, TLS secret)
- CI/CD pipeline with GitHub Actions
- System monitoring and application health scripts
- Optional KubeArmor zero-trust policy

## Setup Instructions

1. Generate TLS certificates:
   ```bash
   openssl req -x509 -nodes -days 365 -newkey rsa:2048 -keyout tls/tls.key -out tls/tls.crt -subj "/CN=wisecow.local"
