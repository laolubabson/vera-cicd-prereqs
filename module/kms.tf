data "aws_caller_identity" "current" {}

resource "aws_kms_key" "k" {
  description         = "Used to encrypt Pipeline S3 artifacts / Terraform remote state files"
  enable_key_rotation = true
  tags    = merge(local.tags, tomap({"Name"= "${var.cust_name}-cicd-cmk"}))
  policy              = <<POLICY
  {
    "Version": "2012-10-17",
    "Statement": [
      {
        "Sid": "Allow admin of the key",
        "Effect": "Allow",
        "Action": ["kms:*"],
        "Principal":{
            "AWS": "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        },
        "Resource": "*"
      }
    ]
  }
  POLICY
}

resource "aws_kms_alias" "a" {
  name          = "alias/${var.cust_name}-cicd-cmk"
  target_key_id = aws_kms_key.k.key_id
}
