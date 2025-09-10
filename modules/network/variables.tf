variable "location" {
  description = "Région Azure"
  type        = string
}

variable "rg_name" {
  description = "Nom du Resource Group"
  type        = string
}

variable "vnet_name" {
  description = "Nom du Virtual Network"
  type        = string
}

variable "vnet_address_space" {
  description = "Plage d'adresse du VNet"
  type        = list(string)
}



variable "subnet_appservice_name" {
  type = string
}

variable "subnet_appservice_prefix" {
  type = list(string)
}

variable "subnet_mysql_prefix" {
  type = list(string)
}

variable "subnet_mysql_name" {
  description = "Nom de subnet dedié a mysql"
  type = string
}