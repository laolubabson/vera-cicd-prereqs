
resource "aws_s3_bucket" "cust_name_terraform_remote_state" {
  bucket = "${var.cust_name}-terraform-remote-state"
  tags    = merge(local.tags, tomap({"Name"= "${var.cust_name}-terraform-remote-state"}))
}

resource "aws_s3_bucket_versioning" "cust_name_terraform_remote_state" {
  bucket = aws_s3_bucket.cust_name_terraform_remote_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

# resource "aws_s3_bucket_acl" "cust_name_terraform_remote_state" {
#   bucket = aws_s3_bucket.cust_name_terraform_remote_state.id
#   acl    = "private"
# }

resource "aws_s3_bucket_logging" "cust_name_terraform_remote_state" {
  bucket = aws_s3_bucket.cust_name_terraform_remote_state.id

  target_bucket = aws_s3_bucket.cust_name_s3_access_log.id
  target_prefix = "s3-access-logs/${var.cust_name}-terraform-remote-state"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cust_name_terraform_remote_state" {
  bucket = aws_s3_bucket.cust_name_terraform_remote_state.bucket
  
    rule {
      apply_server_side_encryption_by_default {
        kms_master_key_id = aws_kms_key.k.arn
        sse_algorithm     = "aws:kms"
      }
    }
}

resource "aws_s3_bucket_policy" "cust_name_terraform_remote_state_policy" {
  bucket = aws_s3_bucket.cust_name_terraform_remote_state.id

  policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [ 
        {
            "Sid": "DenyDeletion",
            "Effect": "Deny",
            "Action": ["s3:Delete*"],
            "Principal": "*",
            "Resource": [
                "${aws_s3_bucket.cust_name_terraform_remote_state.arn}/*", 
                "${aws_s3_bucket.cust_name_terraform_remote_state.arn}"
            ]
        },
        {
            "Sid": "DenyInsecureAccess",
            "Effect": "Deny",
            "Action": ["s3:*"],
            "Principal": "*",
            "Condition": {
                "Bool": {
                    "aws:SecureTransport": "False"
                }
            },
            "Resource": [
                "${aws_s3_bucket.cust_name_terraform_remote_state.arn}/*", 
                "${aws_s3_bucket.cust_name_terraform_remote_state.arn}"
            ]
        },
        {
            "Sid": "DenyInsecurePut",
            "Effect": "Deny",
            "Action": ["s3:PutObject"],
            "Principal": "*",
            "Resource": ["${aws_s3_bucket.cust_name_terraform_remote_state.arn}/*"],
            "Condition": {
                "StringNotEquals": {
                    "s3:x-amz-server-side-encryption": "aws:kms"
                }
            }
        },    
        {
            "Sid": "BucketAccess",
            "Effect": "Allow",
            "Action": [
                "s3:Get*",
                "s3:Put*"
            ],
            "Principal":{
                "AWS": ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
            },
            "Resource": ["${aws_s3_bucket.cust_name_terraform_remote_state.arn}/*"]
        },
        {
            "Sid": "BucketPutAccess",
            "Effect": "Allow",
            "Action": ["s3:ListBucket"],
            "Principal":{
                "AWS": ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"]
            },
            "Resource": ["${aws_s3_bucket.cust_name_terraform_remote_state.arn}"]
        }
    ]
} 
EOF  
}