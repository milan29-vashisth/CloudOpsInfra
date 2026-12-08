
output "resource_group_name" {
  description = "Created resource group name"
  value       = module.resource_group.name
}

output "resource_group_location" {
  description = "Resource group Azure region"
  value       = module.resource_group.location
}
