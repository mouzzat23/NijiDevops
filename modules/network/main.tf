resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  location            = var.location
  address_space       = var.vnet_address_space
 resource_group_name = var.rg_name
}

resource "azurerm_subnet" "subnet_appservice" {
  name                 = var.subnet_appservice_name
  address_prefixes     = var.subnet_appservice_prefix
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name

  delegation {
    name = "delegation-appservice"

    service_delegation {
      name = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }
}

resource "azurerm_subnet" "subnet_mysql" {
  name                 = var.subnet_mysql_name
  address_prefixes     = var.subnet_mysql_prefix
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name

  delegation {
    name = "delegation-mysql"

    service_delegation {
      name = "Microsoft.DBforMySQL/flexibleServers"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }
}
