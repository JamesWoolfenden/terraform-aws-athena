output "workgroup" {
  value       = aws_athena_workgroup.pike
  description = "The name of the Athena workgroup"
  sensitive   = true
}

output "bucket" {
  value       = aws_s3_bucket.examplea
  description = "The name of the S3 bucket"
}

output "database" {
  value       = aws_athena_database.examplea
  description = "The name of the athena database"
  sensitive   = true
}
