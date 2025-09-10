variable "location" {
  description = "Azure region"
  type        = string
}

variable "rg_name" {
  description = "Nom du Resource Group"
  type        = string
}

variable "mysql_name" {
  description = "Nom du serveur MySQL"
  type        = string
}


variable "db_name" {
  description = "Nom de la base de données"
  type        = string
}

variable "admin_username" {
  description = "Nom d’utilisateur admin MySQL"
  type        = string
}

variable "admin_password" {
  description = "Mot de passe admin MySQL"
  type        = string
  sensitive   = true
}

variable "mysql_sku_name" {
  description = "SKU du serveur MySQL"
  type        = string
}

variable "mysql_version" {
  description = "Version MySQL"
  type        = string
}

variable "zone" {
  description = "Zone de disponibilité"
  type        = string
}

variable "storage_gb" {
  description = "Taille de stockage en Go"
  type        = number
}

variable "subnet_id" {
  description = "ID du subnet pour l’intégration réseau"
  type        = string
}
 

