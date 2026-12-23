path "platform/data/postgres/*" {
  capabilities = ["read"]
}

# Each application environment's database password, by name: the databases
# Job creates the role with it.
path "apps/data/artistlabco-com/database" {
  capabilities = ["read"]
}
path "apps/data/artistlabco-com-staging/database" {
  capabilities = ["read"]
}
path "apps/data/plane/database" {
  capabilities = ["read"]
}
path "apps/data/matchmark/database" {
  capabilities = ["read"]
}
path "apps/data/matchmark-staging/database" {
  capabilities = ["read"]
}
path "apps/data/matchmark-staging/server-database" {
  capabilities = ["read"]
}
path "apps/data/matchmark/temporal-database" {
  capabilities = ["read"]
}
path "apps/data/matchmark/temporal-visibility-database" {
  capabilities = ["read"]
}
path "apps/data/cauce/database" {
  capabilities = ["read"]
}
path "apps/data/cauce-staging/database" {
  capabilities = ["read"]
}
path "apps/data/cauce-staging/identity/database" {
  capabilities = ["read"]
}
