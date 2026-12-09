variable "bedrock_foundation_model_agreements" {
  description = <<EOT
Map of bedrock_foundation_model_agreements, attributes below
Required:
    - model_id
    - offer_token
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    model_id    = string
    offer_token = string
    region      = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

