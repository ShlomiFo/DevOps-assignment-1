variable "env" {
  default = "dev"
}

terraform {
  backend "s3" {
    bucket         = "terraform-state-bucket-113"
    key            = "envs/${var.env}/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
