location                        = "francecentral"
rg_name                         = "rg-domus-tf"
vnet_name                       = "vnet-domus"
vnet_address_space              = ["10.0.0.0/16"]
subnet_appservice_name          = "subnet-domus"
subnet_appservice_prefix        = ["10.0.1.0/24"]
subnet_mysql_prefix             = ["10.0.2.0/24"]
storage_account_name            = "storagedomus01"
container_name                  = "tfstate"
app_name                        = "webapp-domus-01"
plan_name                       = "appserviceplan-domus"
sku_name                        = "F1"

mysql_name                      = "mysql-domus"
db_name                         = "bdd_domus"
admin_username                  = "adminmysql"
admin_password                  = "Passw0rd@1234!" # ⚠️ à externaliser dans Key Vault ensuite
mysql_sku_name                  = "B_Standard_B1ms"
mysql_zone                      = "1"
storage_gb                      = 20
mysql_version                   = "8.0.21"
subnet_mysql_name               = "domus-subnet-mysql"




