output "cp_node_ip" {
  description = "Control Plane Node Public IP Address"
  value       = module.network.nic_private_ip
}

output "cp_node_public_ip_fqdn" {
  description = "Control Plane Node Public IP FQDN"
  value       = module.network.public_ip

}
