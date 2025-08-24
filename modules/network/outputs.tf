output "nic_id" {
  description = "The ID of the network interface."
  value       = azurerm_network_interface.nic.id
}

output "nic_private_ip" {
  description = "The private IP address assigned to the network interface."
  value       = azurerm_network_interface.nic.private_ip_address
}

output "public_ip" {
  description = "The public IP address assigned to the network interface, if any."
  value       = azurerm_public_ip.pip.ip_address

}
