module "vpc" {
  source                 = "./module/vpc"
  tags                   = local.tags
  name                   = var.project
  vpc_cidr               = var.vpc_cidr
  public_subnet_cidr_1   = var.public_subnet_cidr_1
  private_subnet_cidr_1  = var.private_subnet_cidr_1
  private_subnet_cidr_2  = var.private_subnet_cidr_2
  destination_cidr_block = var.destination_cidr_block
  availability_zone1     = var.availability_zone1
  availability_zone2     = var.availability_zone2
  availability_zone3     = var.availability_zone3
}

module "ec2" {
  source    = "./module/ec2"
  subnet_id = module.vpc.public_subnet_id
  vpc_id    = module.vpc.vpc_id
  key_name  = "secretkey1"

  tags            = local.tags
  name            = var.project
  instance_type   = var.instance_type
  ssh_allowed_ips = var.ssh_allowed_ips
}

module "rds" {
  source     = "./module/rds"
  subnet_ids = module.vpc.private_subnet_ids
  vpc_id     = module.vpc.vpc_id
  ec2_sg_id  = module.ec2.ec2_sg_id

  tags           = local.tags
  name           = var.project
  db_name        = var.db_name
  db_password    = var.db_password
  db_username    = var.db_username
  instance_class = var.instance_class

}
