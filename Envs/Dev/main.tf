module "vnet" {
  depends_on = [ module.resource_group ]
  source = "../../Modules/virtual_network"
 vnets = var.vnets
}

# module "acr" {
#  depends_on = [ module.resource_group ]
#   source = "../../Modules/ACR"
#   acrs = var.acrs
# }
module "aks" {
  depends_on = [ module.resource_group , module.vnet ]
  source = "../../Modules/AKS"
  akss = var.akss
  
}
 module "log_analytics" {
  depends_on = [ module.resource_group ]
  source = "../../Modules/Log_analytics"
  log_analytics = var.log_analytics
}

#   module "app_insights" {
#     depends_on = [ module.resource_group ]
#   source = "../../Modules/App_insights"
#   app_insights = var.app_insights
# }

# #  module "key_vault" {
#   source = "../../Modules/key_vault"
#   key_vault_resources = var.key_vault_resources
# }

 module "resource_group"{
  source =  "../../modules/Resource_group"
  rgs = var.rgs
 }
# module "azure_policy" {
#   source = "../../Modules/azure_policy"
#   policies = var.policies
# }