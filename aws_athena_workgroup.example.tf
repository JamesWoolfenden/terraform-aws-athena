resource "aws_athena_workgroup" "pike" {
  name = var.workgroup_name

  configuration {
    enforce_workgroup_configuration    = true
    publish_cloudwatch_metrics_enabled = true

    result_configuration {
      output_location = "s3://${aws_s3_bucket.examplea.bucket}/output/"

      encryption_configuration {
        encryption_option = var.encryption_option
        kms_key_arn       = var.kms_key_arn
      }
    }
  }
}
