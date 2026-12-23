terraform {
  backend "s3" {
    bucket       = "tf-state-suresh-1798027898"
    key          = "terraform-aws-lab/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
