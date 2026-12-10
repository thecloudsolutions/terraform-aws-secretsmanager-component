module "secretsmanager" {
  source = "./module"

  for_each = var.secretsmanager_map

  secret           = each.value.secret
  secret_policy    = lookup(each.value, "secret_policy", null)
  secret_rotation  = lookup(each.value, "secret_rotation", null)
  secret_version   = lookup(each.value, "secret_version", null)
  random_passwords = lookup(each.value, "random_passwords", null)
}
