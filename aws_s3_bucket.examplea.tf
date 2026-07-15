
resource "aws_s3_bucket" "examplea" {
  #checkov:skip=CKV2_AWS_62:Query-results bucket has no need for event-driven processing; not applicable to this module's use case.
  #checkov:skip=CKV_AWS_144:Query-results bucket holds regenerable Athena output, not source-of-truth data; cross-region replication is not warranted.
  bucket = var.bucket_name
}

resource "aws_s3_bucket_logging" "examplea" {
  bucket        = aws_s3_bucket.examplea.id
  target_bucket = var.logging_target_bucket
  target_prefix = "${var.bucket_name}/"
}

resource "aws_s3_bucket_versioning" "examplea" {
  bucket = aws_s3_bucket.examplea.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "examplea" {
  bucket = aws_s3_bucket.examplea.id

  rule {
    id     = "expire-objects"
    status = "Enabled"

    expiration {
      days = lookup(var.lifecycle_rules, "expiration_days", 365)
    }

    noncurrent_version_expiration {
      noncurrent_days = lookup(var.lifecycle_rules, "noncurrent_version_expiration_days", 30)
    }

    abort_incomplete_multipart_upload {
      days_after_initiation = lookup(var.lifecycle_rules, "abort_incomplete_multipart_upload_days", 7)
    }
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "examplea" {
  bucket = aws_s3_bucket.examplea.bucket
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = var.kms_key_arn
    }
  }

}
