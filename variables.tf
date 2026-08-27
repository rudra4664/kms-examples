variable "aws_region" {
  description = "AWS region used to provision the KMS key."
  type        = string
  default     = "us-east-1"
}

variable "kms" {
  description = "Configuration for the example KMS key."

  type = object({
    description              = string
    deletion_window_in_days  = number
    enable_key_rotation      = bool
    rotation_period_in_days  = number
    multi_region             = bool
    key_usage                = string
    customer_master_key_spec = string

    alias = object({
      name = string
    })

    owner_principal_list      = list(string)
    admin_principal_list      = list(string)
    user_principal_list       = list(string)
    resource_principal_list   = list(string)
    service_policy_statements = list(any)
    tags                      = map(string)
  })

  default = {
    description              = "Example customer managed KMS key"
    deletion_window_in_days  = 30
    enable_key_rotation      = true
    rotation_period_in_days  = 180
    multi_region             = false
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"

    alias = {
      name = "application-kms-example"
    }

    owner_principal_list      = []
    admin_principal_list      = []
    user_principal_list       = []
    resource_principal_list   = []
    service_policy_statements = []

    tags = {
      Environment = "sandbox"
      Application = "kms-example"
      ManagedBy   = "Terraform"
    }
  }
}
