module "tf-vpc" {
  source      = "./modules/vpc"
  cidr_block  = var.cidr_block
  subnet_cidr = var.subnet_cidr
}

module "tf-sg" {
  source = "./modules/sg"
  vpc_id = module.tf-vpc.vpc_id
}

module "tf-ec2" {
  source = "./modules/ec2"
  sg_id  = module.tf-sg.sg_id
  subnets = module.tf-vpc.subnet_ids
}

module "tf-alb" {
  source = "./modules/alb"
  sg_id  = module.tf-sg.sg_id
  subnet_ids = module.tf-vpc.subnet_ids
  vpc_id = module.tf-vpc.vpc_id
  instances = module.tf-ec2.instances
}