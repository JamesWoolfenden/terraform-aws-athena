# holden:ignore:HLD_TF_026:Module source path is fine
module "athena" {
  source                = "../../"
  kms_key_arn           = aws_kms_key.athena.arn
  bucket_name           = "whoseideaisthisanyway"
  logging_target_bucket = "whoseideaisthisanyway-logs"
}


resource "aws_kms_key" "athena" {
  enable_key_rotation     = true
  deletion_window_in_days = 7

  # explicit key policy granting full access to the account root
  policy = <<POLICY
{
  "Version": "2012-10-17",
  "Id": "key-default-1",
  "Statement": [
    {
      "Sid": "Enable IAM User Permissions",
      "Effect": "Allow",
      "Principal": { "AWS": "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root" },
      "Action": "kms:*",
      "Resource": "*"
    }
  ]
}
POLICY

  lifecycle {
    prevent_destroy = true
  }
}

data "aws_caller_identity" "current" {}
