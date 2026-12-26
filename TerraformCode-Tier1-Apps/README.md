# AWS Terraform Project

This Terraform configuration creates an AWS VPC with public subnets, a security group, EC2 instances, and an Application Load Balancer (ALB) in `ap-south-1`.

## Prerequisites

- Terraform installed (AWS provider version `6.75` or compatible `6.x`)
- AWS CLI installed and credentials configured with `aws configure` or `aws configure sso`
- AWS permissions to create the resources in this project and access the Terraform state bucket
- An S3 bucket named `terraform-bucket-aws-project-pravin` in `ap-south-1`; create it before running `terraform init`

Terraform stores its state in that S3 bucket at `project/terraform.tfstate`, with S3 lockfile locking enabled.

## Steps

1. Open a terminal in this project directory.
2. Create `terraform.tfvars` with your network CIDRs. For example:

   ```hcl
   vpc_cidr    = "10.0.0.0/16"
   subnet_cidr = ["10.0.1.0/24", "10.0.2.0/24"]
   ```

   The default subnet names are `PublicSubnet1` and `PublicSubnet2`. Keep the subnet CIDRs and names aligned, and provide at least two subnets in different Availability Zones for the ALB.

3. Initialize Terraform:

   ```powershell
   terraform init
   ```

4. Check and preview the configuration:

   ```powershell
   terraform validate
   terraform plan
   ```

5. Create the resources:

   ```powershell
   terraform apply
   ```

6. When you no longer need the resources, remove them:

   ```powershell
   terraform destroy
   ```

## Notes

- The security group currently allows HTTP and SSH traffic from anywhere (`0.0.0.0/0`). Restrict SSH access before using this setup beyond testing.
- The EC2 instances are not configured to install or run a web server. The ALB and target group are created, but the targets may not serve HTTP until you deploy an application.
- `terraform destroy` removes the deployed infrastructure, but does not delete the S3 state bucket.
