
variable "vm_name" {
  description = "Name of the Linux VM"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Existing resource group name"
  type        = string
}

variable "vm_size" {
  description = "Azure VM size"
  type        = string
  default     = "Standard_B2s"
}

variable "admin_username" {
  description = "Linux VM admin username"
  type        = string
  default     = "azureadmin"
}

variable "admin_password" {
  description = "Linux VM admin password"
  type        = string
  sensitive   = true
}

variable "subnet_id" {
  description = "Existing subnet resource ID"
  type        = string
}

variable "tags" {
  description = "Resource tags"
  type        = map(string)
  default     = {}
}
variable "admin_ip" {
  description = "Public IP allowed to access VM through SSH"
  type        = string
}