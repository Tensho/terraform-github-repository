run "setup_repository" {
  module {
    source = "../.."
  }

  variables {
    name               = "terraform-github-repository-deploy-keys-test"
    archive_on_destroy = false
  }
}

run "required_attributes" {
  variables {
    repository = run.setup_repository.name

    deploy_keys = {
      "required-attributes" = {
        key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO4wTolg4KCkdfoV22b4RaBrD1yoPwdi7Uwp7TI2gXmg"
      }
    }
  }

  assert {
    condition     = github_repository_deploy_key.default["required-attributes"].title == "required-attributes"
    error_message = "Deploy key 'required-attributes' has not been created"
  }

  assert {
    condition     = github_repository_deploy_key.default["required-attributes"].read_only == true
    error_message = "Deploy key 'required-attributes' is not read-only by default"
  }
}

run "all_attributes" {
  variables {
    repository = run.setup_repository.name

    deploy_keys = {
      "all-attributes" = {
        key       = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPd0qZe3P50/XJuNgTQj4aUvoJz3/TQ19sf0XeVZN4ef"
        read_only = false
      }
    }
  }

  assert {
    condition     = github_repository_deploy_key.default["all-attributes"].read_only == false
    error_message = "Deploy key 'all-attributes' has not been created with write access"
  }
}
