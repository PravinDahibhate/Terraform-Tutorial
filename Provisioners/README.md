# Terraform Provisioner Examples

This repository contains three Terraform examples that each create an AWS EC2
instance and demonstrate a different Terraform provisioner:

| Folder | Provisioner | What it does |
| --- | --- | --- |
| `FileProvisioner` | `file` | Copies `pravin.txt` from the project folder to `/home/ec2-user/pravin.txt` on the instance using SSH. |
| `LocalProvisioner` | `local-exec` | Runs a command on the computer running Terraform and appends the instance's public IP to `/public_ip.txt`. |
| `RemoteProvisioner` | `remote-exec` | Connects to the instance using SSH and creates `/home/ec2-user/happy_learning.txt` with a greeting. |

## Prerequisites

- Terraform installed and available in your terminal.
- An AWS account and credentials configured for the AWS provider and S3 backend
  (for example, through the AWS CLI profile or environment variables).
- An existing AWS VPC subnet and an AMI ID valid for the selected region.
- An EC2 SSH key pair. The public key must be registered by Terraform, and the
  matching private key must be available to the SSH connection.
- For `FileProvisioner`, the source file `FileProvisioner/pravin.txt`.

Each folder has its own `terraform.tfvars`. Update its values for your AWS
environment before running Terraform. The variables are `region`, `bucket_name`,
`key`, `ami`, `instance_type`, and `subnet_id`. Currently, `bucket_name` and
`key` are declared as input variables but are not used by the resource
configuration.

The SSH connection and key-pair configuration in `FileProvisioner` and
`RemoteProvisioner` currently refer to
`C:/Users/pravi/.ssh/id_rsa` and
`C:/Users/pravi/.ssh/id_rsa.pub`. Change these paths in the corresponding
`main.tf` files if your key files are stored elsewhere. Use the private key
only for the SSH connection and the `.pub` file for the AWS key pair.

## Important: Terraform state

All three `backend.tf` files currently configure the same S3 backend bucket,
region, and state key (`prod/terraform.tfstate`). As configured, the folders
will use the same remote state. Before managing these examples as separate
deployments, give each folder a distinct S3 state key in its `backend.tf` and
run `terraform init` again from that folder. The configured S3 bucket must
already exist, and your AWS credentials must allow access to it.

## Run an example

Run these commands from the repository root in PowerShell. Repeat the steps
for the folder you want to deploy:

```powershell
Set-Location .\FileProvisioner
terraform init
terraform validate
terraform plan
terraform apply
```

To try another provisioner, return to the repository root and replace
`FileProvisioner` with `LocalProvisioner` or `RemoteProvisioner`.

Review the plan before applying. When you are finished with an example, run
`terraform destroy` from its folder to remove the resources managed by its
Terraform state.

## Security notes

- The security group in each example allows inbound SSH (port 22) and HTTP
  (port 80) from `0.0.0.0/0`. Restrict these CIDR ranges to trusted addresses
  and only expose ports that the workload needs.
- Keep private keys and AWS credentials out of source control. Do not commit
  Terraform state files or files containing secrets.
- Terraform provisioners run commands during resource creation and are
  generally best suited to learning and bootstrapping tasks. For production
  configuration management, consider a purpose-built approach such as cloud-init
  or AWS Systems Manager.