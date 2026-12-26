terraform {
  backend "s3" {
    bucket       = "devops-platform-tfstate-891913200755"
    key          = "serverless-platform/v2/terraform.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
