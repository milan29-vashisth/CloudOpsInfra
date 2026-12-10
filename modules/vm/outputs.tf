
output "vm_id" {
  description = "Virtual Machine ID"
  value       = azurerm_linux_virtual_machine.vm.id
}

output "vm_name" {
  description = "Virtual Machine name"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "public_ip_address" {
  description = "Public IP address for SSH"
  value       = azurerm_public_ip.vm_pip.ip_address
}

output "private_ip_address" {
  description = "Private IP address"
  value       = azurerm_network_interface.vm_nic.private_ip_address
}

output "admin_username" {
  description = "VM admin username"
  value       = var.admin_username
}

output "managed_identity_principal_id" {
  description = "System assigned managed identity principal ID"
  value       = azurerm_linux_virtual_machine.vm.identity[0].principal_id
}
