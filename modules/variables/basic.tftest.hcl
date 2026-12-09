run "setup_repository" {
  module {
    source = "../.."
  }

  variables {
    name               = "terraform-github-repository-variables-test"
    archive_on_destroy = false
  }
}

run "variables" {
  variables {
    repository = run.setup_repository.name

    variables = {
      "DEPLOY_TARGET" = "production"
      "ACCOUNT_ID"    = "1234567"
    }
  }

  assert {
    condition     = github_actions_variable.default["DEPLOY_TARGET"].value == "production"
    error_message = "Variable 'DEPLOY_TARGET' has not been created"
  }

  assert {
    condition     = github_actions_variable.default["ACCOUNT_ID"].value == "1234567"
    error_message = "Variable 'ACCOUNT_ID' has not been created"
  }
}
