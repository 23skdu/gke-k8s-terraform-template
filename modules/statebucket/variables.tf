variable "project" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}

variable "bucket_name" {
  description = "GCS bucket name for Terraform state"
  type        = string
}

variable "environment" {
  description = "Environment label"
  type        = string
}

variable "kms_key_name" {
  description = "CMEK crypto key ID for bucket encryption. Required for PQC-ready key-management hardening."
  type        = string
  default     = null

  validation {
    condition     = var.kms_key_name == null || trimspace(var.kms_key_name) != ""
    error_message = "kms_key_name must be null or a non-empty KMS crypto key ID."
  }
}

variable "force_destroy" {
  description = "Allow destroying bucket with objects (use false for real state buckets)."
  type        = bool
  default     = false
}
