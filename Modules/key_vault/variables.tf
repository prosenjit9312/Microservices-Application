variable "key_vault_resources" {
  type = map(object({
    vault = object({
      name                          = string
      location                      = string
      resource_group_name           = string
      sku                           = string
      purge_protection_enabled      = bool
      public_network_access_enabled = bool
      tags                          = map(string)
    })
    secrets = map(object({
      name  = string
      value = string
    }))
  }))
}
