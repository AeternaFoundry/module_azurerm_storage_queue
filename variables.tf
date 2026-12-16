variable "storage_queues" {
  description = <<EOT
Map of storage_queues, attributes below
Required:
    - name
    - storage_account_id
Optional:
    - metadata
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name               = string
    storage_account_id = string
    metadata           = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_queues : (
        (can(regex("^[a-z0-9-]+$", v.name))) && (!can(regex("^-", v.name))) && (!can(regex("-$", v.name))) && (length(v.name) >= 3 && length(v.name) <= 63)
      )
    ])
    error_message = "all of: only lowercase alphanumeric characters and hyphens allowed; cannot start with a hyphen; cannot end with a hyphen; must be between 3 and 63 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_queues : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

