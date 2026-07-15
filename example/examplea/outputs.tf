output "workgroup" {
  value       = module.athena.workgroup
  description = "The name of the Athena workgroup"
  sensitive   = true
}

output "bucket" {
  value       = module.athena.bucket
  description = "The name of the S3 bucket"
}

output "database" {
  value       = module.athena.database
  description = "The Name of the Athena database"
  sensitive   = true
}
