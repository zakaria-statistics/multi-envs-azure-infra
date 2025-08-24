variable "resource_group" {
  description = "value for resource group"
}

variable "location" {
  description = "value for location"
}

variable "vnet_name" {
  description = "value for vnet name"
}

variable "address_space" {
  description = "value for address space"
  type        = list(string)
}

variable "subnet_name" {
  description = "value for subnet name"
}

variable "subnet_prefix" {
  description = "value for subnet prefix"
  type        = list(string)
}

variable "nsg_name" {
  description = "value for network security group name"
}


variable "public_ip_name" {
  description = "value for public IP name"
}
variable "nic_name" {
  description = "value for network interface name"
}

variable "open_http_https" {
  description = "Whether to open HTTP and HTTPS ports"
  type        = bool
  default     = false
}
