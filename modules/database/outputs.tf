output "mysql_server_id" {
  value       = azurerm_mysql_flexible_server.mysql_domus.id
  description = "ID du serveur MySQL"
}

output "mysql_fqdn" {
  value       = azurerm_mysql_flexible_server.mysql_domus.fqdn
  description = "FQDN du serveur MySQL"
}
