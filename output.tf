output "artifact_bucket_name" {
  value       = module.cicd.artifact_bucket_name
  description = "artifact bucket name"
}

output "artifact_bucket_arn" {
  value       = module.cicd.artifact_bucket_arn
  description = "artifact bucket arn"
}

output "terraform_state_bucket_arn" {
  value       = module.cicd.terraform_state_bucket_arn
  description = "terraform state bucket arn"
}

output "dynamodb_locks_table_arn" {
  value       = module.cicd.dynamodb_locks_table_arn
  description = "dynamodb locks table arn"
}

output "kms_key_arn" {
  value       = module.cicd.kms_key_arn
  description = "kms key arn"
}


output "access_log_bucket_arn" {
  value       = module.cicd.access_log_bucket_arn
  description = "access log bucket arn"
}


