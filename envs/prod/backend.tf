terraform {
  backend "s3" {
    bucket       = "devops-platform-tfstate-891913200755"
    key          = "serverless-platform/prod/terraform.tfstate"
    region       = "eu-west-2"
    encrypt      = true
    use_lockfile = true
  }
}