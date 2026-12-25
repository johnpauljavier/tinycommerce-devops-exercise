# TinyCommerce DevOps Exercise

A DevOps infrastructure automation exercise demonstrating infrastructure provisioning with Terraform, server configuration with Ansible, and deployment scripting.

## Project Overview

The objective is to prepare the infrastructure and configuration automation for a TinyCommerce application running on AWS EC2.

The proposed architecture consists of:

- **Terraform:** Provisions an EC2 instance and its security group.
- **Ansible:** Installs and configures Nginx and deploys application environment configuration.
- **Ansible Vault:** Protects sensitive configuration variables.
- **Bash:** Coordinates Terraform and Ansible deployment steps.

## Architecture

```text
                 Administrator
                       |
                       | SSH (restricted CIDR)
                       |
                 +-------------+
                 | AWS EC2     |
                 |             |
Customers ------>| Nginx       |
 HTTPS (443)     |             |
                 | Application |
                 | (assumed)   |
                 +-------------+
                       ^
                       |
                 Terraform
                 Infrastructure
                 Provisioning

                 Ansible
                 Configuration
                 Management
```

**Note:** The application installation, systemd service, application listening port, and Nginx reverse-proxy configuration still require confirmation. The diagram represents the intended architecture, not a verified deployment.

## Repository Structure

```text
.
├── deploy/
│   ├── deploy.sh
│   ├── site.yml
│   ├── group_vars/
│   │   └── app/
│   │       └── vault.yml
│   └── templates/
├── inventory
├── main.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── .gitignore
├── .terraform.lock.hcl
├── NOTES.md
└── README.md
```

## Prerequisites

- Terraform
- Ansible
- Ansible Vault
- AWS CLI
- Configured AWS credentials and permissions
- An AWS account and target region
- An EC2-compatible SSH key and network access

## Configuration

Before deployment:

1. Configure the AWS provider region.
2. Replace the placeholder AMI with a valid AMI for the target region.
3. Configure the intended VPC.
4. Supply an approved administrative CIDR.
5. Update the Ansible inventory with the EC2 public IP and appropriate SSH settings.
6. Confirm the application's environment variables and create the required template.
7. Confirm the application installation procedure, systemd service, and listening port.
8. Configure Nginx as a reverse proxy to the application.
9. Provide the Ansible Vault password securely when prompted.

The encrypted Vault file is maintained under `deploy/group_vars/app/vault.yml`. Never commit the Vault password or plaintext secrets.

## Validation

Terraform formatting and validation:

```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

Ansible syntax validation:

```bash
ansible-playbook -i inventory deploy/site.yml --syntax-check --ask-vault-pass
```

Shell script syntax validation:

```bash
bash -n deploy/deploy.sh
```

Additional checks, including Ansible linting and CI pipeline validation, are part of the exercise.

## Deployment

After all configuration prerequisites are satisfied:

```bash
./deploy/deploy.sh
```

The script initializes and validates Terraform, requests confirmation before infrastructure changes, and then executes the Ansible playbook.

**Do not execute the deployment script until the AWS configuration, inventory, application template, and application prerequisites are complete.**

## Known Limitations

- The supplied AMI ID is a placeholder.
- AWS region and VPC configuration need to be specified.
- Terraform state currently uses local storage; production requires secure remote state management.
- The application environment template was not supplied.
- Application installation and systemd service configuration are not included.
- Nginx reverse-proxy configuration remains to be implemented.
- Automatic rollback after a failed Ansible deployment is not implemented.

See [NOTES.md](NOTES.md) for the technical review findings and remediation details.

## Security Considerations

- SSH access is restricted to an operator-supplied administrative CIDR.
- IMDSv2 is required.
- Root EBS volume encryption is enabled.
- Sensitive Ansible variables are stored using Ansible Vault.
- Environment configuration files are restricted to root ownership and mode `0600`.
- Terraform state files, private keys, and secret files are excluded from Git.

## Assessment Scope

This repository represents infrastructure and configuration automation work for the technical exercise. Static validation does not establish that the application has been successfully deployed or tested on AWS.

CI pipeline validation is performed through GitHub Actions pull requests.
