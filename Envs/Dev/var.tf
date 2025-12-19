
variable "key_vault_resources" {
  description = "Key Vaults with secrets"
  type        = map(any)
}

variable "sql_resources" {
  description = "SQL servers with databases"
  type        = map(any)
}