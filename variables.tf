variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "client_id" {
  description = "Azure client ID (App registration)"
  type        = string
}

variable "client_secret" {
  description = "Azure client secret"
  type        = string
  sensitive   = true
}

variable "tenant_id" {
  description = "Azure tenant ID"
  type        = string
}

variable "resource_group" {
  description = "The resource group to deploy into"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "environment" {
  description = "Deployment environment (e.g., dev, prod)"
  type        = string
  default     = "dev"

}

variable "open_http_https" {
  description = "Whether to open HTTP and HTTPS ports"
  type        = bool
  default     = false

}


variable "disk_size_gb" {
  description = "Size of the OS disk in GB"
  type        = number
  default     = 30

}

variable "vm_size" {
  description = "Size of the Virtual Machine"
  type        = string
  default     = "Standard_B1s"

}


variable "address_space" {
  description = "The address space for the virtual network"
  type        = list(string)
}

variable "subnet_prefix" {
  description = "The subnet prefix for the subnet"
  type        = list(string)
}

