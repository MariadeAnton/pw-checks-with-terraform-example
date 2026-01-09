terraform {
  required_providers {
    checkly = {
      source = "checkly/checkly"
      version = "~> 1.0"
    }
  }
}

variable "checkly_api_key" {}
variable "checkly_account_id" {}

provider "checkly" {
  api_key = var.checkly_api_key
  account_id = var.checkly_account_id
}

# Automatically construct a new bundle from source files
data "archive_file" "automatic-pw-bundle" {
  type        = "tar.gz"
  output_path = "automatic-bundle.tar.gz"
  source_dir  = "${path.module}/app/"
  excludes = [
    ".git",
    "node_modules",
    "playwright-report",
    "test-results"
  ]
}

resource "checkly_playwright_code_bundle" "pw-bundle" {
  prebuilt_archive {
    file = data.archive_file.automatic-pw-bundle.output_path
  }
}

# Alternatively, you can manually construct the bundle and reference it here
# resource "checkly_playwright_code_bundle" "pw-bundle" {
#   prebuilt_archive {
#     file = "${path.module}/manual-bundle.tar.gz"
#   }
# }

resource "checkly_playwright_check_suite" "example-pw-check-with-tf" {
  name                      = "Example Playwright check (deployed with TF)"
  activated                 = true
  frequency                 = 1440
  use_global_alert_settings = true

  locations = [
    "eu-central-1"
  ]

  bundle {
    id       = checkly_playwright_code_bundle.pw-bundle.id
    metadata = checkly_playwright_code_bundle.pw-bundle.metadata
  }

  runtime {
    steps {
      test {
        command = "npx playwright test --config \"playwright.config.ts\""
      }
    }

    playwright {
      version = "1.57.0"

      device {
        type = "chromium"
      }

      device {
        type = "firefox"
      }
    }
  }
}