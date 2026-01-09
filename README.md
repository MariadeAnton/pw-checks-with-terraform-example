# Example Playwright Check Suite deployed with Terraform

* [What are Playwright Check Suites?](https://www.checklyhq.com/docs/detect/synthetic-monitoring/playwright-checks/overview/)
* [Getting started with the Terraform provider for Checkly](https://www.checklyhq.com/docs/integrations/iac/terraform/overview/)
* [Checkly Terraform provider docs](https://registry.terraform.io/providers/checkly/checkly/latest/docs)

**Note: We recommend using the [Checkly CLI](https://www.checklyhq.com/docs/cli/overview/) instead of Terraform to deploy PW check suites, since the CLI generally offers a better experience.** For example, the CLI automatically bundles necessary Playwright files, while with Terraform this is a bit more work. That being said, PW check suites are also supported with our Terraform provider, as shown in this repository.

## Playwright code bundle

The minimum items required for the [`checkly_playwright_code_bundle`](https://registry.terraform.io/providers/checkly/checkly/latest/docs/resources/playwright_code_bundle) include:
* package.json
* package-lock.json (or equivalent for other package managers)
* playwright.config.ts
* Any relevant source code for running your Playwright tests

It may be easier to include your full Playwright suite (exclude .git, node_modules, etc.). If the archive gets too large, you can remove unused files.

You can construct the code bundle automatically using the `archive_file` data source. Otherwise, you will need to manually bundle the code with a command like `tar`.
