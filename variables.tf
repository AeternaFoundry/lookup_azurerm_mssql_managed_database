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
        can(regex("^[^<>*%&:\\\\\\/?]{0,127}[^\\s.<>*%&:\\\\\\/?]$", v.name))
      )
    ])
    error_message = "can't end with '.' or ' ', can't contain '<,>,*,%,&,:,\\,/,?' or control characters, and can't have more than 128 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.mssql_managed_database_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_instance_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

