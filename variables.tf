variable "oracle_exadata_infrastructures" {
  description = <<EOT
Map of oracle_exadata_infrastructures, attributes below
Required:
    - compute_count
    - display_name
    - location
    - name
    - resource_group_name
    - shape
    - storage_count
Optional:
    - customer_contacts
    - database_server_type
    - storage_server_type
    - tags
    - zones
    - maintenance_window (block):
        - days_of_week (optional)
        - hours_of_day (optional)
        - lead_time_in_weeks (optional)
        - months (optional)
        - patching_mode (optional)
        - preference (optional)
        - weeks_of_month (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    compute_count        = number
    display_name         = string
    location             = string
    name                 = string
    resource_group_name  = string
    shape                = string
    storage_count        = number
    customer_contacts    = optional(list(string))
    database_server_type = optional(string)
    storage_server_type  = optional(string)
    tags                 = optional(map(string))
    zones                = optional(set(string))
    maintenance_window = optional(list(object({
      days_of_week       = optional(list(string))
      hours_of_day       = optional(list(number))
      lead_time_in_weeks = optional(number)
      months             = optional(list(string))
      patching_mode      = optional(string)
      preference         = optional(string)
      weeks_of_month     = optional(list(number))
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.compute_count >= 2 && v.compute_count <= 32
      )
    ])
    error_message = "must be between 2 and 32"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.database_server_type == null || (length(v.database_server_type) >= 1 && length(v.database_server_type) <= 255)
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        (length(v.display_name) >= 1 && length(v.display_name) <= 255) && (can(regex("^[\\p{L}_]", v.display_name))) && (!can(regex("--", v.display_name)))
      )
    ])
    error_message = "all of: must be between 1 and 255 characters; must start with a letter or underscore (_); must not contain any consecutive hyphers (--)"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.storage_count >= 3 && v.storage_count <= 64
      )
    ])
    error_message = "must be between 3 and 64"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.maintenance_window == null || alltrue([for item in v.maintenance_window : (item.lead_time_in_weeks == null || (item.lead_time_in_weeks >= 1 && item.lead_time_in_weeks <= 4))])
      )
    ])
    error_message = "must be between 1 and 4"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.maintenance_window == null || alltrue([for item in v.maintenance_window : (item.patching_mode == null || (contains(["NonRolling", "Rolling"], item.patching_mode)))])
      )
    ])
    error_message = "must be one of: \"NonRolling\", \"Rolling\""
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.maintenance_window == null || alltrue([for item in v.maintenance_window : (item.preference == null || (contains(["CustomPreference", "NoPreference"], item.preference)))])
      )
    ])
    error_message = "must be one of: \"CustomPreference\", \"NoPreference\""
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.maintenance_window == null || alltrue([for item in v.maintenance_window : (item.weeks_of_month == null || (alltrue([for x in item.weeks_of_month : x >= 1 && x <= 4])))])
      )
    ])
    error_message = "must be between 1 and 4"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.storage_server_type == null || (length(v.storage_server_type) >= 1 && length(v.storage_server_type) <= 255)
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  validation {
    condition = alltrue([
      for k, v in var.oracle_exadata_infrastructures : (
        v.zones == null || (alltrue([for x in v.zones : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 7 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

