variable "mssql_managed_database_lookup" {
  description = <<EOT
Map of mssql_managed_database_lookup, attributes below
Required:
    - managed_instance_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    managed_instance_id = string
    name                = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_database_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_instance_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

