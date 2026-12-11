
variable "resource_group_name" {
  description = "Name of the CloudOps development resource group"
  type        = string
  default     = "cloudops-dev-eastus-rg"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)

  default = {
    Project     = "CloudOps"
    Environment = "Development"
    ManagedBy   = "Terraform"
    Owner       = "DevOps"
  }
}
variable "admin_ip_address" {
  description = "Your public IPv4 address with /32 CIDR for SSH access"
  type        = string
}
variable "admin_password" {
  description = "Linux VM administrator password"
  type        = string
  sensitive   = true
}