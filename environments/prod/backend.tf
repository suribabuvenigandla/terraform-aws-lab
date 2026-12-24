terraform {
  backend "s3" {
    bucket       = "tf-state-suribabu-1798032187"
    key          = "envs/prod/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
