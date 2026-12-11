module "resource_group" {
  source = "../../modules/resource-group"

  name     = var.resource_group_name
  location = var.location

  tags = var.tags
}

module "networking" {
  source = "../../modules/networking"

  vnet_name           = "cloudops-dev-vnet"
  location            = "East US"
  resource_group_name = "cloudops-dev-eastus-rg"

  address_space = ["10.0.0.0/16"]
  admin_ip_address="192.168.1.10/32"

  tags = {
    Environment = "Dev"
    Project     = "CloudOps"
    ManagedBy   = "Terraform"
  }
}
