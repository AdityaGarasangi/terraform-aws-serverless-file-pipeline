terraform {
  backend "s3" {
    bucket       = "tfstate-backend"
    key          = "serverless-file-pipeline-tf/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true


    assume_role = {
      role_arn     = "arn:aws:iam::521459853239:role/tfOps"
      session_name = "terraform-ops"
    }
  }
}