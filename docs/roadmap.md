# Roadmap

## P1 - KMS/CMEK/GCS State Encryption Hardening (PQC-Ready Key Management)

This repo is infrastructure (Terraform), not application crypto. The goal is to harden data-at-rest controls for Terraform state and GKE-adjacent storage, and make key management ready for post-quantum (PQC) hybrid envelope-encryption workflows used by applications.

### Current inventory

| Area | Current control | Gap / risk |
|---|---|---|
| Terraform state GCS bucket (`modules/statebucket`) | Versioning enabled; uniform bucket access; public access prevention enforced; lifecycle rules | **No CMEK/KMS encryption configured**; no explicit TLS-only policy note beyond GCS defaults; no access logging/retention policy variables |
| GKE cluster (`modules/gke`) | Private nodes, Workload Identity, shielded nodes, network policy, datapath v2, logging/monitoring | No boot-disk/database-encryption/CMEK options surfaced; secrets encryption/KMS not configured at cluster level |
| KMS module | **Missing** (no `modules/kms`) | No customer-managed key ring/key, no rotation controls, no outputs for CMEK bindings |
| Secrets/other storage | Secret Manager module exists | No CMEK wiring documented; no rotation/runbook for key management |
| Tests | Terratest plan-only fixture exists | No assertions for CMEK/KMS wiring or state bucket encryption settings |

### P1.1 - Add Cloud KMS module (CMEK)
- [ ] Create `modules/kms` with key ring + crypto key for state/cluster/app use (configurable name, location, rotation period, purpose, prevent_destroy).
- [ ] Default to automatic rotation (90 days) and labels; expose key ID/resource ID outputs.
- [ ] Add IAM binding support for GCS/GKE/Secret Manager service agents to use CMEK.

### P1.2 - Harden GCS Terraform state bucket with CMEK
- [ ] Add CMEK (`encryption.default_kms_key_name`) to `modules/statebucket` and require/plumb key from KMS module.
- [ ] Add variables for retention policy, logging, soft delete/autoclass (where appropriate), and force_destroy guard.
- [ ] Document TLS-in-transit default (GCS HTTPS) and access controls (UBLA/PAP already enabled).

### P1.3 - Wire CMEK into root module
- [ ] Add root variables/outputs for KMS and state bucket CMEK.
- [ ] Update `tf/modules.tf` to create KMS and pass key to state bucket.
- [ ] Optionally expose CMEK for additional resources (GKE boot disks / Secret Manager) in future-safe variables.

### P1.4 - Terratest / CI
- [ ] Update Terratest shared fixture and plan assertions to include KMS module and state bucket CMEK attribute.
- [ ] Add/adjust golden/expected resource checks and variable validation coverage.

### P1.5 - Migration / operations / PQC readiness
- [ ] Document migration: create KMS key/ring, grant Storage service agent `roles/cloudkms.cryptoKeyEncrypterDecrypter`, set bucket default CMEK, rewrite existing objects if required.
- [ ] Document key rotation/re-encryption runbook and break-glass disable procedure.
- [ ] Document PQC readiness: application data uses NIST PQC/hybrid ML-KEM-wrapped DEKs (client-side envelope encryption) before upload to GCS; Cloud KMS CMEK remains classical KEK/root of trust until GCP provides PQC-native primitives.
