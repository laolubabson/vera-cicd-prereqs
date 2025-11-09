
resource "aws_s3_bucket" "cust_name_s3_access_log" {
  bucket = "${var.cust_name}-s3-access-log"
  tags    = merge(local.tags, tomap({"Name"= "${var.cust_name}-s3-access-log"}))
}

# resource "aws_s3_bucket_acl" "cust_name_s3_access_log" {
#   bucket = aws_s3_bucket.cust_name_s3_access_log.id
#   acl    = "log-delivery-write"
# }

resource "aws_s3_bucket_server_side_encryption_configuration" "cust_name_s3_access_log" {
  bucket = aws_s3_bucket.cust_name_s3_access_log.bucket
  
    rule {
      apply_server_side_encryption_by_default {
        kms_master_key_id = aws_kms_key.k.arn
        sse_algorithm     = "aws:kms"
      }
    }
}