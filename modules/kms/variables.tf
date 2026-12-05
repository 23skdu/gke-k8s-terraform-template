variable "project" {
  description = "GCP project ID"
  type        = string
}

variable "location" {
  description = "KMS location (region)"
  type        = string
}

variable "environment" {
  description = "Environment label"
  type        = string
}

variable "key_ring_name" {
  description = "KMS key ring name prefix"
  type        = string
  default     = "gke-keyring"
}

variable "key_name" {
  description = "KMS crypto key name prefix"
  type        = string
  default     = "gke-cmek"
}

variable "rotation_period_days" {
  description = "Key rotation period in days (CMEK KEK rotation; apps must rewrap DEKs for PQC hybrid envelopes)."
  type        = number
  default     = 90

  validation {
    condition     = var.rotation_period_days >= 30 && var.rotation_period_days <= 365
    error_message = "rotation_period_days must be between 30 and 365."
  }
}

