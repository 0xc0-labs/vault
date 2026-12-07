# token-role

Vault token roles, for a machine whose session must outlast a login and renew
itself: today `vm-dev-01` (the repo README, vm-dev-01's Vault session).

- A token created from the role is an orphan, renewable, with a period and no
  max TTL: it lives as long as it is renewed within each period.
- `allowed_policies` is the only policy a token from the role may carry. The
  policy `admin` grants `update` on `auth/token/create/<role>` and nothing
  broader.
- `bound_cidrs` limits the addresses a token works from.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.12 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | 5.12.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_vault"></a> [vault](#provider\_vault) | 5.12.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [vault_token_auth_backend_role.main](https://registry.terraform.io/providers/hashicorp/vault/5.12.0/docs/resources/token_auth_backend_role) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_roles"></a> [roles](#input\_roles) | Token roles by name: the policies a token created from the role may carry, its renewal period in seconds, and the addresses it works from. | <pre>map(object({<br/>    policies    = list(string)<br/>    period      = optional(number, 86400)<br/>    bound_cidrs = list(string)<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_role_names"></a> [role\_names](#output\_role\_names) | Names of the token roles. |
<!-- END_TF_DOCS -->
