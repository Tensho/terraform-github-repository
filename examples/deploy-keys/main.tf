# tflint-ignore: terraform_required_version
module "example_repository" {
  source = "../.."

  name        = "terraform-github-repository-deploy-keys-example"
  description = "Example repository with deploy keys managed by Terraform"
  visibility  = "private"

  archive_on_destroy = false
}

module "example" {
  source = "../../modules/deploy-keys"

  repository = module.example_repository.name

  deploy_keys = {
    "github-actions" = {
      key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIInAUGMG7AKUfwRGG9/TzFIPHpVDyoq0/YicbB1CBlcZ"
    }
  }
}
