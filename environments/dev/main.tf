
module "resource_group" {
  source = "../../modules/resource-group"

  name     = var.resource_group_name
  location = var.location

  tags = var.tags
}

module "networking" {
  source = "../../modules/networking"

  vnet_name           = "cloudops-dev-vnet"
  location            = var.location
  resource_group_name = var.resource_group_name

  address_space = ["10.0.0.0/16"]

  admin_ip_address = var.admin_ip_address

  tags = var.tags
}

module "vm" {
  source = "../../modules/vm"

  vm_name             = "cloudops-dev-vm"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = module.networking.subnet_id

  vm_size        = "Standard_B2s"
  admin_username = "azureadmin"
  admin_password = var.admin_password

  admin_ip = var.admin_ip_address

  tags = var.tags
}
