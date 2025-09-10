output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}



output "subnet_appservice_id" {
  value = azurerm_subnet.subnet_appservice.id
}

output "subnet_mysql_id" {
  value = azurerm_subnet.subnet_mysql.id
}


