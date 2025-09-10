output "vnet_id" {
  value = module.network.vnet_id
}

output "subnet_id" {
  value = module.network.subnet_id
}

###appservice variable

output "appservice_name" {
  value = module.appservice.appservice_name
}

output "appservice_id" {
  value = module.appservice.appservice_id
}

###storage variables

output "storage_account_name" {
  value = module.storage.storage_account_name
}

output "storage_account_id" {
  value = module.storage.storage_account_id
}

output "container_name" {
  value = module.storage.container_name
}

output "container_id" {
  value = module.storage.container_id
}

output "integration_id" {
  description = "ID de la VNet Integration"
  value       = module.integration.vnet_integration_id
}

output "mysql_server_id" {
  description = "ID du serveur MySQL flexible"
  value       = module.database.mysql_server_id
}

output "mysql_fqdn" {
  description = "Nom DNS (FQDN) du serveur MySQL"
  value       = module.database.mysql_fqdn
}
