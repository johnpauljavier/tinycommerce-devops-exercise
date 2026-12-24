# Technical Review Notes

## Terraform

- Restricted SSH ingress to an operator-supplied admin CIDR. The original rule allowed SSH connection attempts from any IPv4 address. The approved range must be supplied before deployment.

- Changed the EC2 security group association to use `vpc_security_group_ids` and the security group's ID instead of its name.

- State management: Local state is excluded from Git, but it remains on the operator's machine. Before production, configure a private, encrypted S3 backend with versioning and state locking. Restrict access to the deployment role and authorized operators.

- Added input validation for the administrative SSH CIDR. This prevents invalid IPv4 CIDR values and explicitly rejects unrestricted SSH access through `0.0.0.0/0`. Additional validation may be needed to reject other overly broad ranges.

- Required IMDSv2 by setting `http_tokens` to `required`. This prevents the instance from accepting IMDSv1 requests.

- Enabled root EBS volume encryption to protect stored data at rest.

- AMI configuration: The supplied AMI ID appears to be a placeholder. A valid AMI must be selected for the target AWS region before deployment.

- AWS region: The provider does not explicitly define a region. Configure the deployment region through AWS provider settings or environment configuration.

- VPC configuration: The security group does not explicitly specify a VPC ID. Production deployments should identify the intended VPC rather than rely on the default VPC.

## Ansible

- Removed hardcoded database credentials from the playbook and moved them into an encrypted Ansible Vault variables file.

- Created the application configuration directory before deploying the environment file.

- Restricted application environment file permissions to `0600` and ownership to `root`, limiting access to sensitive configuration values.

- Replaced unconditional service restarts with an Ansible handler. The TinyCommerce service is restarted only when the application environment template changes.

- Used fully qualified Ansible module names (`ansible.builtin`) for clarity and lint compatibility.

- Application deployment: The playbook assumes the TinyCommerce application and its systemd service already exist. The supplied files do not define an application installation or service setup procedure.

- Missing application template: The playbook references `templates/app.env.j2`, but the template was not supplied. The required environment variables and configuration format must be confirmed before deployment.

- Nginx configuration: Nginx is installed, but no reverse-proxy configuration is provided. The application listening port and upstream configuration must be confirmed before configuring Nginx.

## Deployment Script

- Added Bash strict mode using `set -euo pipefail` to stop execution when commands fail or undefined variables are used.

- Added an error trap to report the line where deployment fails.

- Added project-root detection so the script can be executed from different working directories.

- Added Terraform initialization and validation before applying infrastructure changes.

- Removed Terraform's `-auto-approve` option to require operator confirmation before infrastructure changes.

- The script does not currently implement automatic rollback if Ansible configuration fails after Terraform successfully provisions infrastructure. Recovery and cleanup procedures should be considered before production use.
