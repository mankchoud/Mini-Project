# .tflint.hcl
config {
  # Enable local and remote module inspection
  call_module_type = "all"

  # Return non-zero when issues are found
  force = false
}

# AWS provider plugin
plugin "aws" {
  enabled = true
  version = "0.47.0"
  source  = "github.com/terraform-linters/tflint-ruleset-aws"
}

# Terraform language rules
plugin "terraform" {
  enabled = true
  preset  = "recommended"
}