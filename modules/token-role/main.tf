# Orphan, so it outlives the login that created it; periodic, so it lives as
# long as it is renewed within the period and has no max TTL.
resource "vault_token_auth_backend_role" "main" {
  for_each = var.roles

  role_name        = each.key
  allowed_policies = each.value.policies
  orphan           = true
  renewable        = true
  token_period     = each.value.period
  token_type       = "service"

  token_bound_cidrs = each.value.bound_cidrs
}
