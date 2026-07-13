terraform {
  backend "s3" {
    bucket       = "devsecops-state-s3"
    key          = "env/project/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
    encrypt      = true
  }
}