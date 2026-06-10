
module "security_group" {

  source = "../modules/security-group"

  vpc_id  = module.vpc.vpc_id
  sg_name = "${var.environment}-web-sg"
}

module "ec2" {

  source = "../modules/ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type

  subnet_id = module.vpc.public_subnets[0]
  sg_id = module.security_group.sg_id
}

module "vpc" {

  source  = "terraform-aws-modules/vpc/aws"
  version = "5.21.0"

  name = "dev-vpc"

  cidr = "10.0.0.0/16"

  azs = [
    "us-east-2a",
    "us-east-2b"
  ]

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]
}