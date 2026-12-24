module "vpc" {
  source = "../.../../../modules/vpc"

  vpc_cidr    = "10.1.0.0/16"
  environment = var.environment
}
