output "role_names" {
  description = "Names of the token roles."
  value       = keys(vault_token_auth_backend_role.main)
}
