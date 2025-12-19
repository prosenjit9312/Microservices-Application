rgs = {
  rg1 = {
    name     = "pro-rg12"
    location = "eastus"
    tags = {
      team  = "pros"
      owner = "devops"
    }
  }
}

vnets = {
  "vnet1" = {
    name = "dev-vnet"
    rg_name = "pro-rg"
    location = "West US"
    address_space = ["10.3.0.0/16"]
    tags = {
        project = "new-infra"
    }
    subnets = [
  { name = "subnet1", address_prefix = "10.3.1.0/24" },
  { name = "subnet2", address_prefix = "10.3.2.0/24" },
  { name = "subnet3", address_prefix = "10.3.3.0/24" },
]
  }
}

akss = {
  aks1 = {
    name       = "aks-cluster-1"
    location   = "East US"
    rg_name    = "pro-rg"
    dns_prefix = "aks1dns"
    default_node_pool = {
      name       = "default"
      node_count = 2
      vm_size = "Standard_D2s_v3"

    }
    identity = {
      type = "SystemAssigned"
    }
    tags = {
      Environment = "dev"
    }
  }

  aks2 = {
    name       = "aks-cluster-2"
    location   = "West US"
    rg_name    = "pro-rg"
    dns_prefix = "aks2dns"
    default_node_pool = {
      name       = "default"
      node_count = 3
      vm_size    =  "Standard_D2s_v3"

    }
    identity = {
      type = "SystemAssigned"
    }
    tags = {
      Environment = "prod"
    }
  }
}

acrs = {
  acr1 = {
    name                          = "promyacr12"
    resource_group_name           = "pro-rg"
    location                      = "West US"
    sku                           = "Premium"
    admin_enabled                 = false
    public_network_access_enabled = false
    tags = {
      environment = "prod"
      cost        = "fin-team"
    }
  }
}



log_analytics = {
    log1 = {
      name                = "dev-law"
      location            = "East US"
      resource_group_name = "pro-rg"
      sku                 = "PerGB2018"
      retention_in_days   = 30
    }
  }

  
  app_insights = {
    ai1 = {
      name                = "dev-appinsights"
      location            = "East US"
      resource_group_name = "pro-rg"
      application_type    = "web"
      workspace_id        = null
    }
  }

policies = {
  "deny-http-storage" = {
    display_name = "Deny Non-HTTPS Storage"
    policy_id    = "/providers/Microsoft.Authorization/policyDefinitions/xxxxxx"
  }

  "allowed-locations" = {
    display_name = "Allow Only Approved Locations"
    policy_id    = "/providers/Microsoft.Authorization/policyDefinitions/yyyyyy"
  }

  "enforce-tags" = {
    display_name = "Enforce Required Tags"
    policy_id    = "/providers/Microsoft.Authorization/policyDefinitions/zzzzzz"
  }
}
key_vault_resources = {
  kv1 = {
    vault = {
      name                          = "prod-kv123"
      location                      = "centralindia"
      resource_group_name           = "pro-rg"
      sku                           = "standard"
      purge_protection_enabled      = true
      public_network_access_enabled = true
      tags = {
        env = "prod"
      }
    }
    secrets = {
      dbpass = {
        name  = "db-password"
        value = "MySecurePassword123"
      }
      storage = {
        name  = "storage-key"
        value = "XYZ123"
      }
    }
  }
}


sql_resources = {
  sql1 = {
    server = {
      name                = "dev-sqlserver"
      location            = "East US"
      resource_group_name = "dev-rg"
      version             = "12.0"
      admin_login         = "sqladmin"
      admin_password      = "P@ssw0rd!"
      tags                = { environment = "dev" }
    }
    databases = {
      db1 = {
        name    = "appdb"
        edition = "Standard"
        sku     = "S0"
        tags    = { environment = "dev" }
      }
    }
  }
}
