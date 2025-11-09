output "artifact_bucket_name" {
  value       = aws_s3_bucket.cust_name_cicd_artifact.id
  description = "artifact bucket name"
}

output "artifact_bucket_arn" {
  value       = aws_s3_bucket.cust_name_cicd_artifact.arn
  description = "artifact bucket arn"
}

output "terraform_state_bucket_arn" {
  value       = aws_s3_bucket.cust_name_terraform_remote_state.arn
  description = "terraform state bucket arn"
}

output "access_log_bucket_arn" {
  value       = aws_s3_bucket.cust_name_s3_access_log.arn
  description = "access log bucket arn"
}

# output "pipelines_approval_sns_arn" {
#   value       = aws_sns_topic.cust_name_pipelines_approvals.arn
#   description = "approval sns arn"
# }

output "dynamodb_locks_table_arn" {
  value       = aws_dynamodb_table.cust_name_terraform_locks.arn
  description = "dynamodb locks table arn"
}

output "kms_key_arn" {
  value       = aws_kms_key.k.arn
  description = "kms key arn"
}

# output "slack_notification_lambda_arn" {
#   value       = aws_lambda_function.cust_name_slack_notification.arn
#   description = "slack notification lambda arn"
# }

output "sns_topic_arn" {
  value       = aws_sns_topic.this.arn
  description = "sns topic arn"
}