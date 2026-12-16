variable "cosmosdb_mongo_role_definitions" {
  description = <<EOT
Map of cosmosdb_mongo_role_definitions, attributes below
Required:
    - cosmos_mongo_database_id
    - role_name
Optional:
    - inherited_role_names
    - privilege (block):
        - actions (required)
        - resource (required, block):
            - collection_name (optional)
            - db_name (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cosmos_mongo_database_id = string
    role_name                = string
    inherited_role_names     = optional(list(string))
    privilege = optional(list(object({
      actions = list(string)
      resource = object({
        collection_name = optional(string)
        db_name         = optional(string)
      })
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
      for k, v in var.cosmosdb_mongo_role_definitions : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cosmos_mongo_database_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_mongo_role_definitions : (
        length(v.role_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_mongo_role_definitions : (
        v.inherited_role_names == null || (alltrue([for x in v.inherited_role_names : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_mongo_role_definitions : (
        v.privilege == null || alltrue([for item in v.privilege : (alltrue([for x in item.actions : length(x) > 0]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_mongo_role_definitions : (
        v.privilege == null || alltrue([for item in v.privilege : (item.resource.collection_name == null || (length(item.resource.collection_name) >= 1 && length(item.resource.collection_name) <= 255))])
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_mongo_role_definitions : (
        v.privilege == null || alltrue([for item in v.privilege : (item.resource.db_name == null || (length(item.resource.db_name) >= 1 && length(item.resource.db_name) <= 255))])
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
}

