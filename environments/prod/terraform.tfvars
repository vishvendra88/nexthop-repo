environment  = "prod"
project_name = "nexthop"

resource_groups = {
  main = {
    location = "eastus"
  }
}

vnets = {
  main = {
    rg_key        = "main"
    address_space = ["10.30.0.0/16"]
  }
}

subnets = {
  app = {
    vnet_key         = "main"
    address_prefixes = ["10.30.1.0/24"]
  }
}

nsgs = {
  app = {
    rg_key     = "main"
    subnet_key = "app"
    security_rules = [
      {
        name                       = "AllowSSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "AllowHTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "AllowHTTPS"
        priority                   = 120
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}

public_ips = {
  app1 = {
    rg_key = "main"
  }
}

vms = {
  app1 = {
    rg_key        = "main"
    subnet_key    = "app"
    public_ip_key = "app1"
    size          = "Standard_D2s_v3"
  }
}

admin_username                  = "azureuser"
disable_password_authentication = false

# Pass admin_password securely via TF_VAR_admin_password or -var="admin_password=..." before applying.
