terraform {
  backend "s3" {
    bucket = "jenkins-server-bucket-nrjydv1997"
    key = "jenkins-server/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt = true
  }
}