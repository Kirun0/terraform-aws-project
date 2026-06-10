terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket-kirun1469"  # must be unique
    key            = "env/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}
