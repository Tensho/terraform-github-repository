run "setup_repository" {
  module {
    source = "../.."
  }

  variables {
    name               = "terraform-github-repository-environments-test"
    visibility         = "public"
    archive_on_destroy = false
  }
}

run "required_attributes" {
  variables {
    repository = run.setup_repository.name

    environments = {
      "required-attributes" = {}
    }
  }

  assert {
    condition     = github_repository_environment.default["required-attributes"].environment == "required-attributes"
    error_message = "Environment 'required-attributes' has not been created"
  }

  assert {
    condition     = length(github_repository_environment_deployment_policy.default) == 0 && length(github_actions_environment_variable.default) == 0
    error_message = "Deployment policies or variables have been created without patterns or variables"
  }
}

run "patterns_without_custom_branch_policies" {
  command = plan

  variables {
    repository = run.setup_repository.name

    environments = {
      "patterns-without-custom-branch-policies" = {
        branch_patterns = ["main"]
      }
    }
  }

  expect_failures = [
    var.environments,
  ]
}

run "all_attributes" {
  variables {
    repository = run.setup_repository.name

    environments = {
      "all-attributes" = {
        wait_timer          = 5
        can_admins_bypass   = false
        prevent_self_review = true

        reviewers = {
          users = [892721]
        }

        deployment_branch_policy = {
          protected_branches     = false
          custom_branch_policies = true
        }

        branch_patterns = ["main", "release/*"]
        tag_patterns    = ["v*"]

        variables = {
          "DEPLOY_TARGET" = "production"
        }
      }
    }
  }

  assert {
    condition     = github_repository_environment.default["all-attributes"].wait_timer == 5
    error_message = "Wait timer has not been set"
  }

  assert {
    condition     = github_repository_environment.default["all-attributes"].can_admins_bypass == false
    error_message = "Admins are allowed to bypass deployment protections"
  }

  assert {
    condition     = github_repository_environment.default["all-attributes"].prevent_self_review == true
    error_message = "Self review has not been prevented"
  }

  assert {
    condition     = github_repository_environment.default["all-attributes"].reviewers[0].users == toset([892721])
    error_message = "Reviewers have not been set"
  }

  assert {
    condition     = github_repository_environment.default["all-attributes"].deployment_branch_policy[0].custom_branch_policies == true
    error_message = "Custom deployment branch policies have not been enabled"
  }

  assert {
    condition     = github_repository_environment_deployment_policy.default["all-attributes/branch/release/*"].branch_pattern == "release/*"
    error_message = "Branch deployment policy has not been created"
  }

  assert {
    condition     = github_repository_environment_deployment_policy.default["all-attributes/tag/v*"].tag_pattern == "v*"
    error_message = "Tag deployment policy has not been created"
  }

  assert {
    condition     = github_actions_environment_variable.default["all-attributes/DEPLOY_TARGET"].value == "production"
    error_message = "Environment variable has not been created"
  }
}
