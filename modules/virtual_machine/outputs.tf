output "vm_ids" {
  description = "IDs of the created VMs"
  value       = azurerm_virtual_machine.vm[*].id
}
