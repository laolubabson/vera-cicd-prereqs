module "cicd" {
  source            = "./module"
  cust_name         = var.cust_name
  env               = "prod"
  project           = var.project
  repository        = "vera-cicd-prereqs"
  owner             = var.owner
  deploy_role       = "arn:aws:iam::${var.devops_account_id}:role/${var.deploy_role}"
  devops_account_id = var.devops_account_id
}


