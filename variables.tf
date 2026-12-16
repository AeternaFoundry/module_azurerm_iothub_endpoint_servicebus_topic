variable "iothub_endpoint_servicebus_topics" {
  description = <<EOT
Map of iothub_endpoint_servicebus_topics, attributes below
Required:
    - iothub_id
    - name
    - resource_group_name
Optional:
    - authentication_type
    - connection_string
    - connection_string_key_vault_id (with connection_string_key_vault_secret_name, reads connection_string from Key Vault instead)
    - connection_string_key_vault_secret_name (with connection_string_key_vault_id, reads connection_string from Key Vault instead)
    - endpoint_uri
    - entity_path
    - identity_id
    - subscription_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    iothub_id                               = string
    name                                    = string
    resource_group_name                     = string
    authentication_type                     = optional(string)
    connection_string                       = optional(string)
    connection_string_key_vault_id          = optional(string)
    connection_string_key_vault_secret_name = optional(string)
    endpoint_uri                            = optional(string)
    entity_path                             = optional(string)
    identity_id                             = optional(string)
    subscription_id                         = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.iothub_endpoint_servicebus_topics : (
        (v.connection_string_key_vault_id == null) == (v.connection_string_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both connection_string_key_vault_id and connection_string_key_vault_secret_name, or neither"
  }
}

