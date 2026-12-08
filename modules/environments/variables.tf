variable "repository" {
  description = "Repository name to manage deployment environments in."
  type        = string
}

variable "environments" {
  description = "Environment names mapped to their protection rules, deployment branch and tag patterns, and Actions variables. Reviewers are user and team IDs. Branch and tag patterns require `deployment_branch_policy.custom_branch_policies` to be `true`."
  type = map(object({
    wait_timer          = optional(number)
    can_admins_bypass   = optional(bool)
    prevent_self_review = optional(bool)

    reviewers = optional(object({
      users = optional(set(number))
      teams = optional(set(number))
    }))

    deployment_branch_policy = optional(object({
      protected_branches     = bool
      custom_branch_policies = bool
    }))

    branch_patterns = optional(set(string), [])
    tag_patterns    = optional(set(string), [])
    variables       = optional(map(string), {})
  }))
  default = {}

  validation {
    condition = alltrue([
      for environment in values(var.environments) :
      length(environment.branch_patterns) + length(environment.tag_patterns) == 0 || try(environment.deployment_branch_policy.custom_branch_policies, false) == true
    ])

    error_message = "Branch and tag patterns require deployment_branch_policy.custom_branch_policies to be true."
  }
}
