resource "azurerm_mysql_flexible_server" "mysql_domus" {
  name                   = var.mysql_name
  resource_group_name    = var.rg_name
  location               = var.location
  administrator_login    = var.admin_username
  administrator_password = var.admin_password
  sku_name               = var.mysql_sku_name
  version                = var.mysql_version
  delegated_subnet_id    = var.subnet_id
  zone                   = var.zone
  
  storage {
    size_gb = var.storage_gb
  }


  tags = {
    environment = "dev"
    project     = "DomusV"
  }
}

resource "azurerm_mysql_flexible_server" "this" {
  name                   = var.mysql_name
  location               = var.location
  resource_group_name    = var.rg_name
  administrator_login    = var.admin_username
  administrator_login_password = var.admin_password

  sku_name   = "B_Standard_B1ms"
  version    = "8.0"
  storage_mb = 32768

  delegated_subnet_id = var.subnet_id

  high_availability {
    mode = "Disabled"
  }

  backup {
    backup_retention_days = 7
  }

  tags = var.tags
}

