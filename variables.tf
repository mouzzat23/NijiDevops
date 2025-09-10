variable "location" {
  type = string
}

variable "rg_name" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "vnet_address_space" {
  type = list (string)
}



variable "storage_account_name" {
  type        = string
}

variable "container_name" {
  type        = string
}

variable "app_name" {
  type = string
}

variable "plan_name" {
  type = string
}

variable "sku_name" {
  type = string
}

variable "mysql_name" {
  type = string
}

variable "db_name" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  sensitive = true
}

variable "mysql_sku_name" {
  type = string
}


variable "mysql_zone" {
  description = "Zone de disponibilité pour le serveur MySQL"
  type        = string
}

variable "storage_gb" {
  description = "Taille de stockage du serveur MySQL en Go"
  type        = number
}

variable "mysql_version" {
  description = "Version de MySQL à utiliser"
  type        = string
}

variable "subnet_mysql_name" {
  description = "Nom du subnet pour MySQL"
  type        = string
}

variable "subnet_mysql_prefix" {
  description = "Plage d’adresses du subnet MySQL"
  type        = list(string)
}


variable "subnet_appservice_prefix" {
  type        = list(string)
  description = "Prefix for App Service subnet"
}

variable "subnet_appservice_name" {
  type        = string
  description = "Name of the App Service subnet"
}
