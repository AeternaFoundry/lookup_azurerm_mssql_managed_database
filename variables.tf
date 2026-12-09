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
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

