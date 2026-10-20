# Terraform AWS Mini Project

Terraform configuration for deploying a basic web application environment on AWS. The Terraform root module and child modules are in [`TFCode`](./TFCode/).

## 1. Architecture

The root Terraform module wires together four child modules:

```text
                         Internet
                            |
                    Internet Gateway (VPC)
                            |
                        Public subnets
                            |
                            |
                Application Load Balancer
                            |
                      Target Group
                       /        \
                 EC2 instance  EC2 instance

                       

Security group is attached to the ALB and EC2 instances.
```

The VPC module creates the network and public subnets. The security group module creates the shared security group. The EC2 module launches instances in the subnets. The ALB module creates a public load balancer and registers the instances as targets.

## 2. Components Created

- **VPC:** VPC using the configured CIDR block.
- **Subnets:** Public subnets using the configured CIDR ranges, distributed across available Availability Zones. Public IP assignment is enabled.
- **Internet Gateway and route table:** Provides a default route to the internet and associates the route table with the subnets.
- **Security group:** Allows inbound HTTP (port 80), SSH (port 22), and outbound traffic.
- **EC2 instances:** Two `t3.micro` Amazon Linux instances by default, each placed in a subnet and configured to serve a basic page on port 80.
- **Application Load Balancer:** Internet-facing ALB with an HTTP listener on port 80, a target group, and target registrations for the EC2 instances.
- **Remote Terraform state:** An S3 backend is configured in `TFCode/backend.tf`.

## 3. Prerequisites

- Terraform installed. Terraform 1.10 or later is recommended because the S3 backend uses `use_lockfile`.
- AWS credentials configured for Terraform, with permissions to manage the resources described above.
- An S3 bucket created before initialization for the remote Terraform state. The current backend is configured with bucket `terraform-bucket-created-manually-ui-pd`, key `prod/terraform.tfstate`, and region `ap-south-1`. Update `TFCode/backend.tf` if using a different bucket.
- The configured AWS region, `ap-south-1`, must have at least two available Availability Zones for the default two subnets and instances.

## 4. Sequence of Component Creation

Terraform builds the dependency graph from resource references; independent resources may be created in parallel. At a high level, provisioning follows this order:

1. **VPC and networking:** Create the VPC, Internet Gateway, route table, and subnets; associate the route table with the subnets.
2. **Security group:** Create the security group in the VPC.
3. **EC2 instances:** Launch instances in the subnets and attach the security group.
4. **Load balancer:** Create the ALB in the subnets, create its target group and listener, and register the EC2 instances as targets.

To initialize and review the deployment, run these commands from `TFCode`:

```powershell
terraform init
terraform validate
terraform plan
```

After reviewing the plan, create the infrastructure with `terraform apply`. Remove it with `terraform destroy` when it is no longer needed.

## 5. Variables

The root module accepts these input variables, declared in `TFCode/variables.tf`:

| Variable | Type | Description |
| --- | --- | --- |
| `cidr_block` | `string` | CIDR range for the VPC. |
| `subnet_cidr` | `list(string)` | CIDR ranges for the subnets. |

Child modules also define internal inputs and defaults. For example, the EC2 module defaults to names `ec2-1` and `ec2-2`, and the VPC module defaults to subnet names `pubsubnet-1` and `pubsubnet-2`. The root module passes the VPC, subnet, security group, and instance IDs between modules.

## 6. `terraform.tfvars`

[`TFCode/terraform.tfvars`](./TFCode/terraform.tfvars) supplies values for the root-module variables:

```hcl
cidr_block  = "10.0.0.0/16"
subnet_cidr = ["10.0.1.0/24", "10.0.2.0/24"]
```

Edit this file to customize the VPC and subnet CIDR ranges. Ensure each subnet CIDR is within the VPC CIDR and that there are enough available subnets for the EC2 instances and load balancer.

## Security Note

The current security group allows SSH from `0.0.0.0/0`, exposing port 22 to the internet. Restrict SSH ingress to trusted IP addresses before using this configuration outside a temporary or controlled environment.
