output "vm_ids" {
  description = "List of VM IDs"
  value       = azurerm_linux_virtual_machine.cp.id
}
