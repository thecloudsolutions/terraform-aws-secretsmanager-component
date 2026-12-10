resource "aws_secretsmanager_secret" "this" {
  region                         = var.region
  description                    = var.description
  force_overwrite_replica_secret = var.force_overwrite_replica_secret
  kms_key_id                     = var.kms_key_id
  name                           = var.name
  name_prefix                    = var.name_prefix
  policy                         = var.policy
  recovery_window_in_days        = var.recovery_window_in_days

  dynamic "replica" {
    for_each = var.replica != null ? var.replica : []

    content {
      kms_key_id = replica.value.kms_key_id
      region     = replica.value.region
    }
  }

  type = var.type

  tags = var.tags
}
