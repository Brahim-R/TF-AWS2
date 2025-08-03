module "vpc" {
  source               = "./modules/vpc"
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidr   = var.public_subnet_cidr
  private_subnet_cidr  = var.private_subnet_cidr
  private_subnet2_cidr = var.private_subnet2_cidr
}

module "security_groups" {
  source              = "./modules/security_groups"
  vpc_id              = module.vpc.vpc_id
  ec2_ssh_cidr_blocks = ["0.0.0.0/0"]
}

module "ec2" {
  source                 = "./modules/ec2"
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = module.vpc.public_subnet_id
  subnet_id2             = module.vpc.public_subnet_id
  vpc_security_group_ids = [module.security_groups.ec2_sg_id]
}

module "rds" {
  source                = "./modules/rds"
  db_username           = var.db_username
  db_password           = var.db_password
  db_name               = "appdb"
  private_subnet_ids    = [module.vpc.private_subnet_id, module.vpc.private_subnet2_id]
  rds_security_group_id = module.security_groups.rds_sg_id
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = "private-bucket-${random_id.bucket_suffix.hex}"
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}
