resource "azurerm_key_vault_access_policy" "terraform_access" {
  for_each = var.key_vault_resources

  key_vault_id = azurerm_key_vault.kv[each.key].id
  tenant_id    = data.azurerm_client_config.current.tenant_id
  object_id    = data.azurerm_client_config.current.object_id  # Terraform login user/SP

  secret_permissions = [
    "Get",
    "Set",
    "List",
    "Delete",
    "Purge",
    "Recover"
  ]
}
