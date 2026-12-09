# tflint-ignore: terraform_required_version
module "example_repository" {
  source = "../.."

  name        = "terraform-github-repository-variables-example"
  description = "Example repository with Actions variables managed by Terraform"
  visibility  = "private"

  archive_on_destroy = false
}

module "example" {
  source = "../../modules/variables"

  repository = module.example_repository.name

  variables = {
    "DEPLOY_URL"     = "https://example.com"
    "RELEASE_PREFIX" = "release-"
  }
}
