
variable "kms_key_arn" {
  type        = string
  description = "The ARN of your KMS key in AWS"
  sensitive   = true
  validation {
    condition     = can(regex("^arn:aws:kms:[^:]+:[0-9]{12}:key/[A-Fa-f0-9-]+$", var.kms_key_arn)) && length(var.kms_key_arn) > 0
    error_message = "kms_key_arn must be a valid KMS key ARN, e.g. arn:aws:kms:<region>:<account-id>:key/<key-id>"
  }
}

variable "workgroup_name" {
  type        = string
  description = "Name of the workgroup"
  default     = "examplea"
  validation {
    condition     = length(var.workgroup_name) > 0
    error_message = "workgroup_name must not be empty."
  }
}

variable "encryption_option" {
  type        = string
  description = "The encryption option for the Athena database"
  default     = "SSE_KMS"
  validation {
    condition     = contains(["SSE_KMS", "SSE_S3"], var.encryption_option)
    error_message = "encryption_option must be one of: SSE_KMS, SSE_S3"
  }
}

variable "bucket_name" {
  type        = string
  description = "Name of the S3 bucket"
  validation {
    condition     = length(var.bucket_name) > 0 && can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.bucket_name))
    error_message = "bucket_name must be a valid S3 bucket name (3-63 characters, lowercase letters, numbers, dots and hyphens)."
  }
}

variable "database" {
  type        = string
  description = "Name of the database"
  default     = "mydatabase"
  validation {
    condition     = length(var.database) > 0 && can(regex("^[a-zA-Z0-9_-]+$", var.database))
    error_message = "database must not be empty and may contain only letters, numbers, underscores and hyphens."
  }
}

variable "logging_target_bucket" {
  type        = string
  description = "The name of the S3 bucket where access logs will be stored"
  validation {
    condition     = length(var.logging_target_bucket) > 0 && can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.logging_target_bucket))
    error_message = "logging_target_bucket must be a valid S3 bucket name (3-63 characters, lowercase letters, numbers, dots and hyphens)."
  }
}

variable "lifecycle_rules" {
  type        = map(any)
  description = "Lifecycle rules for the S3 bucket (expiration_days, noncurrent_version_expiration_days and abort_incomplete_multipart_upload_days)."
  validation {
    condition     = can(var.lifecycle_rules["expiration_days"]) && can(var.lifecycle_rules["noncurrent_version_expiration_days"]) && can(var.lifecycle_rules["abort_incomplete_multipart_upload_days"]) && var.lifecycle_rules["expiration_days"] > 0 && var.lifecycle_rules["noncurrent_version_expiration_days"] > 0 && var.lifecycle_rules["abort_incomplete_multipart_upload_days"] > 0
    error_message = "lifecycle must include positive numeric values for expiration_days, noncurrent_version_expiration_days and abort_incomplete_multipart_upload_days."
  }
  default = {
    expiration_days                        = 365
    noncurrent_version_expiration_days     = 30
    abort_incomplete_multipart_upload_days = 7
  }
}
