terraform {
  backend "s3" {
    bucket       = "tfstatebckt456"
    key          = "terraform/project/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}