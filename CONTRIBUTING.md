# Contributing

This project uses [conventional commits](https://www.conventionalcommits.org/en/v1.0.0/).

## Prerequisites

```shell
mise install
prek install
tflint --init
```

### Provider Authentication

Fetch secrets from 1Password with [fnox](https://github.com/jdx/fnox) (see `fnox.local.toml`):

```shell
fnox exec -- terraform test
```

Or export them manually:

```shell
export GITHUB_OWNER=<REDACTED>
export GITHUB_TOKEN=<REDACTED>
```

Use a [fine-grained personal access token](https://github.com/settings/personal-access-tokens) with:

* **Repository access**: All repositories (required to create new repositories)
* **Repository permissions** → **Administration**: Read and write (create, delete, rulesets)
* **Repository permissions** → **Environments**: Read and write (environment variables)
* **Repository permissions** → **Issues**: Read and write (labels)
* **Repository permissions** → **Variables**: Read and write (Actions variables)
* **Repository permissions** → **Webhooks**: Read and write (webhooks)
* **Organization permissions** → **Members**: Read and write (test teams)

## Testing

Run the root module test suite:

```shell
terraform init
terraform test -verbose
```

Run a sub-module test suite:

```shell
cd modules/access
terraform init
terraform test -verbose
```

```shell
cd modules/actions
terraform init
terraform test -verbose
```

```shell
cd modules/autolinks
terraform init
terraform test -verbose
```

```shell
cd modules/environments
terraform init
terraform test -verbose
```

```shell
cd modules/labels
terraform init
terraform test -verbose
```

```shell
cd modules/rulesets
terraform init
terraform test -verbose
```

```shell
cd modules/variables
terraform init
terraform test -verbose
```

```shell
cd modules/webhooks
terraform init
terraform test -verbose
```
