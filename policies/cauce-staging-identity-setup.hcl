# Cauce staging's Zitadel setup Job stores the two credentials Zitadel
# generates, so no person handles them. It can write this one path and cannot
# read it back (README, Secrets).
path "apps/data/cauce-staging/identity/credentials" {
  capabilities = ["create", "update"]
}
