provider "aws" {
  region = var.region
   assume_role {
       role_arn = "arn:aws:iam::${var.devops_account_id}:role/${var.deploy_role}"
   }
}


terraform {
  required_providers {
    aws = "<= 4.32.0"
  }
  backend "s3" {
    encrypt = true

    bucket         = "tela-terraform-remote-state" 
    dynamodb_table = "tela-terraform-locks"        
    region         = "eu-west-1"
    key            = "tela-cicd-pre-reqs/terraform.tfstate" 
    kms_key_id     = "arn:aws:kms:eu-west-1:463886700031:key/536c03f9-bd3b-49d8-b5d4-770de14f7e21"
  }
}