variable "ram_permissions" {
  description = <<EOT
Map of ram_permissions, attributes below
Required:
    - name
    - policy_template
    - resource_type
Optional:
    - region
    - tags
    - timeouts (block):
        - delete (optional)
EOT

  type = map(object({
    name            = string
    policy_template = string
    resource_type   = string
    region          = optional(string)
    tags            = optional(map(string))
    timeouts = optional(object({
      delete = optional(string)
    }))
  }))
}

