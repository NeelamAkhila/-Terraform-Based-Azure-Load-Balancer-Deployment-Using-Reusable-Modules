
output "vm_ids" {
  description = "Virtual Machine IDs"
  value       = azurerm_linux_virtual_machine.vm[*].id
}

output "vm_names" {
  description = "Virtual Machine names"
  value       = azurerm_linux_virtual_machine.vm[*].name
}

output "vm_private_ips" {
  description = "VM private IP addresses"
  value       = [for nic in var.nic-id : nic]
}

