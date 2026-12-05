output "cluster_name" {
  description = "GKE cluster name"
  value       = module.gke.cluster_name
}

output "cluster_endpoint" {
  description = "GKE cluster endpoint"
  value       = module.gke.cluster_endpoint
  sensitive   = true
}

output "cluster_location" {
  description = "GKE cluster location"
  value       = module.gke.cluster_location
}

output "cluster_id" {
  description = "GKE cluster ID"
  value       = module.gke.cluster_id
}

output "cluster_ca_certificate" {
  description = "Base64 encoded CA certificate"
  value       = module.gke.cluster_ca_certificate
  sensitive   = true
}

output "service_account_email" {
  description = "Cluster service account email"
  value       = module.iam.service_account_email
}

output "network_name" {
  description = "VPC network name"
  value       = module.networking.network_name
}

output "subnet_name" {
  description = "Subnet name"
  value       = module.networking.subnet_name
}

output "backup_plan_id" {
  description = "Backup plan ID"
  value       = module.backup.backup_plan_id
}

output "state_bucket_name" {
  description = "GCS state bucket name"
  value       = module.statebucket.bucket_name
}


output "kms_key_ring_id" {
  description = "KMS key ring ID for CMEK"
  value       = module.kms.key_ring_id
}

output "kms_crypto_key_id" {
  description = "KMS crypto key ID used for state bucket CMEK"
  value       = module.kms.crypto_key_id
}

output "kms_rotation_period_days" {
  description = "CMEK rotation period in days"
  value       = module.kms.rotation_period_days
}
