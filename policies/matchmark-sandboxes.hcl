# A sandbox's init container copies the factory's runner from a private image
# of ghcr.io/0xc0-labs. It can only read packages, as for the apps role.
path "apps/data/shared/ghcr-pull" {
  capabilities = ["read"]
}
