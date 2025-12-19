
 resource "azurerm_mssql_server" "sql" {
    for_each = var.sql_resources
  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  location                     = each.value.location
  version                      = each.value.version
  administrator_login          = each.value.admin_login
  administrator_login_password = each.value.admin_password
  tags                         = each.value.tags
}

resource "azurerm_mssql_database" "db" {
  for_each = var.sql_resources
  name                = each.value.name
  server_id        = azurerm_mssql_server.sql[each.value.server_key].id
  tags                = each.value.tags
}
