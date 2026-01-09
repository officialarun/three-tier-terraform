# Multi-Cloud Terraform Scaffold

This repository contains a modular Terraform scaffold for deploying a Dockerized NGINX app (with self-signed OpenSSL certs) to AWS and Azure. It demonstrates best-practice patterns for multi-environment, multi-cloud deployments, remote state, and CI/CD examples.

Highlights:
- Reusable Terraform modules: networking, compute, loadbalancer, nginx-app
- Environment folders: `environments/dev`, `environments/prod`
- AWS and Azure examples with toggles
- Dockerfile + OpenSSL entrypoint to run NGINX over HTTPS
- CI examples for Azure Pipelines and Jenkins

Quick start (adapt variables and backend):

1. Configure credentials for the provider(s) you will use (AWS/Azure CLI or env vars).
2. Edit backend config in `environments/<env>/backend.tf` to point to your S3/DynamoDB or Azure Storage.
3. From an environment folder (e.g. `environments/dev`) run:

```cmd
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

See the `README` sections inside modules for further details and adapt the variables for your account.

Local test - build and run the nginx container (Linux/macOS):

```bash
cd modules/nginx-app
docker build -t nginx_app:local .
docker run -p 443:443 -p 80:80 nginx_app:local
```

On Windows PowerShell (example):

```powershell
cd modules\nginx-app
docker build -t nginx_app:local .
docker run -p 443:443 -p 80:80 nginx_app:local
```

The container generates a self-signed cert on startup. Visit https://localhost and accept the browser warning.

Files mapping to requirements:
- `modules/aws/*` - AWS VPC, subnets, NAT, EC2, ALB
- `modules/azure/*` - placeholders and guidance for Azure VNet, VM, App Gateway
- `modules/nginx-app/*` - Dockerized NGINX app, OpenSSL entrypoint, config
- `environments/*` - per-environment terraform vars and backend config examples
- `ci/*` - Azure DevOps and Jenkins pipeline examples

Next steps:
- Replace backend.tf placeholders with your S3/DynamoDB or Azure Storage details.
- Fill in provider credentials or use CI service connections.
- Implement Azure modules following the READMEs if you need Azure provisioning.

