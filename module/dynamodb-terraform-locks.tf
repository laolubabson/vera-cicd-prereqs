
resource "aws_dynamodb_table" "cust_name_terraform_locks" {
  name           = "${var.cust_name}-terraform-locks"
  read_capacity  = 5
  write_capacity = 5
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
  tags    = merge(local.tags, tomap({"Name" = "${var.cust_name}-terraform-locks"}))
}