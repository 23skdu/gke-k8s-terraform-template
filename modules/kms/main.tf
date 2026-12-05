terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.0"
    }
  }
}

resource "google_kms_key_ring" "main" {
  name     = "${var.key_ring_name}-${var.environment}"
  location = var.location
  project  = var.project
}

resource "google_kms_crypto_key" "main" {
  name            = "${var.key_name}-${var.environment}"
  key_ring        = google_kms_key_ring.main.id
  rotation_period = "${var.rotation_period_days * 86400}s"
  purpose         = "ENCRYPT_DECRYPT"

  lifecycle {
    prevent_destroy = false
  }

  labels = {
    environment = var.environment
    managed-by  = "terraform"
    pqc-ready   = "app-layer-ml-kem-envelope"
  }
}

# NOTE: Grant the GCS service agent roles/cloudkms.cryptoKeyEncrypterDecrypter
# on this key before enabling bucket CMEK in a real project. The data source for
# the service agent requires credentials; keep binding out of plan-only module.
