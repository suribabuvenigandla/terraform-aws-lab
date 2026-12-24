module "security_group" {
  source      = "../.../../../modules/security-group"
  vpc_id      = module.vpc.vpc_id
  app_port    = 80
  environment = var.environment
}

module "ec2" {
  source             = "../.../../../modules/ec2"
  instance_type      = var.instance_type
  subnet_id          = module.vpc.public_subnet_ids[0]
  security_group_ids = [module.security_group.security_group_id]
  app_port           = 80
}

module "nlb" {
  source             = "../.../../../modules/nlb"
  vpc_id             = module.vpc.vpc_id
  public_subnet_ids  = module.vpc.public_subnet_ids
  target_instance_id = module.ec2.instance_id
  app_port           = 80
}
