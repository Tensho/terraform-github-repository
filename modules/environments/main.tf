locals {
  deployment_policies = merge(
    merge([
      for environment, config in var.environments : {
        for pattern in config.branch_patterns : "${environment}/branch/${pattern}" => {
          environment    = environment
          branch_pattern = pattern
          tag_pattern    = null
        }
      }
    ]...),
    merge([
      for environment, config in var.environments : {
        for pattern in config.tag_patterns : "${environment}/tag/${pattern}" => {
          environment    = environment
          branch_pattern = null
          tag_pattern    = pattern
        }
      }
    ]...),
  )

  variables = merge([
    for environment, config in var.environments : {
      for name, value in config.variables : "${environment}/${name}" => {
        environment = environment
        name        = name
        value       = value
      }
    }
  ]...)
}

resource "github_repository_environment" "default" {
  for_each = var.environments

  repository          = var.repository
  environment         = each.key
  wait_timer          = each.value.wait_timer
  can_admins_bypass   = each.value.can_admins_bypass
  prevent_self_review = each.value.prevent_self_review

  dynamic "reviewers" {
    for_each = each.value.reviewers[*]

    content {
      users = reviewers.value.users
      teams = reviewers.value.teams
    }
  }

  dynamic "deployment_branch_policy" {
    for_each = each.value.deployment_branch_policy[*]

    content {
      protected_branches     = deployment_branch_policy.value.protected_branches
      custom_branch_policies = deployment_branch_policy.value.custom_branch_policies
    }
  }
}

resource "github_repository_environment_deployment_policy" "default" {
  for_each = local.deployment_policies

  repository     = var.repository
  environment    = github_repository_environment.default[each.value.environment].environment
  branch_pattern = each.value.branch_pattern
  tag_pattern    = each.value.tag_pattern
}

resource "github_actions_environment_variable" "default" {
  for_each = local.variables

  repository    = var.repository
  environment   = github_repository_environment.default[each.value.environment].environment
  variable_name = each.value.name
  value         = each.value.value
}
