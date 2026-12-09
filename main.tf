resource "azurerm_cosmosdb_mongo_role_definition" "cosmosdb_mongo_role_definitions" {
  for_each = var.cosmosdb_mongo_role_definitions

  cosmos_mongo_database_id = each.value.cosmos_mongo_database_id
  role_name                = each.value.role_name
  inherited_role_names     = each.value.inherited_role_names

  dynamic "privilege" {
    for_each = each.value.privilege != null ? each.value.privilege : []
    content {
      actions = privilege.value.actions
      resource {
        collection_name = privilege.value.resource.collection_name
        db_name         = privilege.value.resource.db_name
      }
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

