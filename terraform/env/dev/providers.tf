provider "aws" {
  # Region can be overridden via TF_VAR_region or environment variables.
  region = var.region

  # Default tags applied to supported resources.
  default_tags {
    tags = var.default_tags
  }
}

