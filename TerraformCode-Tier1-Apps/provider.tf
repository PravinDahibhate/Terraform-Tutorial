terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.75"
    }
  }
 
 backend "s3" {
   bucket = "terraform-bucket-aws-project-pravin"
   key = "project/terraform.tfstate"
   region = "ap-south-1"
   encrypt = true
   use_lockfile = true
 }

}

provider "aws" {
  region = "ap-south-1"
}
