terraform {
  required_version = ">= 1.0.0"
  backend "s3" {
    bucket       = "shaunak-ki-s3-bucket"
    key          = "statefile/terraform.tfstate"
    region       = "ap-southeast-1"
    encrypt      = true
    use_lockfile = true
  }
}