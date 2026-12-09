# resource "random_string" "suffix" {
#   length  = 6
#   special = false
#   upper   = false
# }

# resource "azurerm_resource_group" "state" {
#   name     = "cloudops-tfstate-rg"
#   location = "East US"

#   tags = {
#     Project   = "CloudOps"
#     ManagedBy = "Terraform"
#   }
# }

# resource "azurerm_storage_account" "state" {
#   name                     = "cloudopstfstate${random_string.suffix.result}"
#   resource_group_name      = azurerm_resource_group.state.name
#   location                 = azurerm_resource_group.state.location
#   account_tier             = "Standard"
#   account_replication_type = "LRS"

#   min_tls_version                 = "TLS1_2"
#   https_traffic_only_enabled      = true
#   allow_nested_items_to_be_public = false

#   tags = {
#     Project   = "CloudOps"
#     ManagedBy = "Terraform"
#   }
# }

# resource "azurerm_storage_container" "state" {
#   name                  = "tfstate"
#   storage_account_id    = azurerm_storage_account.state.id
#   container_access_type = "private"
# }
