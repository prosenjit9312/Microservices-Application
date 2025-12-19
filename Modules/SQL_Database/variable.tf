variable "sql_resources" {
  description = "SQL servers with their databases"
  type = map(object({
    server = object({
      name                = string
      location            = string
      resource_group_name = string
      version             = string
      admin_login         = string
      admin_password      = string
      tags                = map(string)
    })
    databases = map(object({
      name    = string
      edition = string
      sku     = string
      tags    = map(string)
    }))
  }))
}
