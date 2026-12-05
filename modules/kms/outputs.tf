output "key_ring_id" {
  description = "KMS key ring ID"
  value       = google_kms_key_ring.main.id
}

output "key_ring_name" {
  description = "KMS key ring name"
  value       = google_kms_key_ring.main.name
}

output "crypto_key_id" {
  description = "KMS crypto key ID"
  value       = google_kms_crypto_key.main.id
}

output "crypto_key_name" {
  description = "KMS crypto key name"
  value       = google_kms_crypto_key.main.name
}

output "rotation_period_days" {
  description = "Configured rotation period in days"
  value       = var.rotation_period_days
}
