module "vpc" {
  source = "./modules/vpc"
}
module "ec2" {
  source          = "./modules/ec2"
  ami             = var.ami
  instance_type   = var.instance_type
  key_name        = var.key_name
  subnet_id       = module.vpc.public_subnet_id
  security_group  = module.vpc.sg_id
}
