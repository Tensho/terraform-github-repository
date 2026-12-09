run "setup_repository" {
  module {
    source = "../.."
  }

  variables {
    name               = "terraform-github-repository-webhooks-test"
    archive_on_destroy = false
  }
}

run "required_attributes" {
  variables {
    repository = run.setup_repository.name

    webhooks = {
      "required-attributes" = {
        url    = "https://example.com/required-attributes"
        events = ["push"]
      }
    }
  }

  assert {
    condition     = github_repository_webhook.default["required-attributes"].configuration[0].url == "https://example.com/required-attributes"
    error_message = "Webhook 'required-attributes' has not been created"
  }

  assert {
    condition     = github_repository_webhook.default["required-attributes"].active == true
    error_message = "Webhook 'required-attributes' is not active by default"
  }

  assert {
    condition     = github_repository_webhook.default["required-attributes"].configuration[0].content_type == "json"
    error_message = "Webhook 'required-attributes' content type is not JSON by default"
  }

  assert {
    condition     = github_repository_webhook.default["required-attributes"].configuration[0].insecure_ssl == false
    error_message = "Webhook 'required-attributes' skips TLS verification by default"
  }
}

run "all_attributes" {
  variables {
    repository = run.setup_repository.name

    webhooks = {
      "all-attributes" = {
        url          = "https://example.com/shared"
        events       = ["issue_comment", "pull_request", "pull_request_review_comment", "push"]
        active       = false
        content_type = "form"
        insecure_ssl = true
        secret       = "all-attributes-secret"
      }

      "same-url" = {
        url    = "https://example.com/shared"
        events = ["push"]
      }
    }
  }

  assert {
    condition     = github_repository_webhook.default["all-attributes"].events == toset(["issue_comment", "pull_request", "pull_request_review_comment", "push"])
    error_message = "Webhook 'all-attributes' events have not been set"
  }

  assert {
    condition     = github_repository_webhook.default["all-attributes"].active == false
    error_message = "Webhook 'all-attributes' is active"
  }

  assert {
    condition     = github_repository_webhook.default["all-attributes"].configuration[0].content_type == "form"
    error_message = "Webhook 'all-attributes' content type has not been set"
  }

  assert {
    condition     = github_repository_webhook.default["all-attributes"].configuration[0].insecure_ssl == true
    error_message = "Webhook 'all-attributes' TLS verification has not been disabled"
  }

  assert {
    condition     = github_repository_webhook.default["same-url"].configuration[0].url == github_repository_webhook.default["all-attributes"].configuration[0].url
    error_message = "Webhooks sharing the same URL have not been created"
  }
}
