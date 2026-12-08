run "setup_repository" {
  module {
    source = "../.."
  }

  variables {
    name               = "terraform-github-repository-autolinks-test"
    archive_on_destroy = false
  }
}

run "required_attributes" {
  variables {
    repository = run.setup_repository.name

    autolinks = {
      "REQ-" = {
        target_url_template = "https://example.com/REQ-<num>"
      }
    }
  }

  assert {
    condition     = github_repository_autolink_reference.default["REQ-"].target_url_template == "https://example.com/REQ-<num>"
    error_message = "Autolink reference 'REQ-' has not been created"
  }

  assert {
    condition     = github_repository_autolink_reference.default["REQ-"].is_alphanumeric == true
    error_message = "Autolink reference 'REQ-' is not alphanumeric by default"
  }
}

run "all_attributes" {
  variables {
    repository = run.setup_repository.name

    autolinks = {
      "ALL-" = {
        target_url_template = "https://example.com/ALL-<num>"
        is_alphanumeric     = false
      }
    }
  }

  assert {
    condition     = github_repository_autolink_reference.default["ALL-"].is_alphanumeric == false
    error_message = "Autolink reference 'ALL-' has not been created"
  }
}
