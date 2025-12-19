data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  for_each = var.key_vault_resources

  name                          = each.value.vault.name
  location                      = each.value.vault.location
  resource_group_name           = each.value.vault.resource_group_name
  sku_name                      = each.value.vault.sku

  tenant_id                     = data.azurerm_client_config.current.tenant_id
  purge_protection_enabled      = each.value.vault.purge_protection_enabled
  public_network_access_enabled = each.value.vault.public_network_access_enabled
  tags                          = each.value.vault.tags
}

resource "azurerm_key_vault_secret" "secrets" {
  for_each = merge([
    for kv_name, kv_data in var.key_vault_resources :
    {
      for secret_key, secret in kv_data.secrets :
      "${kv_name}-${secret_key}" => {
        kv_name = kv_name
        name    = secret.name
        value   = secret.value
      }
    }
  ]...)

  name         = each.value.name
  value        = each.value.value
  key_vault_id = azurerm_key_vault.kv[each.value.kv_name].id
}
