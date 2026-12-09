resource "github_repository_deploy_key" "default" {
  for_each = var.deploy_keys

  repository = var.repository
  title      = each.key
  key        = each.value.key
  read_only  = each.value.read_only
}
