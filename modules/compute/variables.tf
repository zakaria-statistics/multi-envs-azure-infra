variable "resource_group" {
  description = "The resource group to deploy into"
}

variable "location" {
  description = "The Azure region to deploy resources in"
}

variable "name" {
  description = "The name of the Virtual Machine"
}

variable "nic_id" {
  description = "The ID of the network interface to attach to the Virtual Machine"
  type        = string
}

variable "size" {
  description = "The size of the Virtual Machine"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "The admin username for the Virtual Machine"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "The SSH public key for the Virtual Machine"
  type        = string
  sensitive   = true
}

variable "os_disk_name" {
  description = "The name of the OS disk"
}

variable "disk_size_gp" {
  description = "The size of the OS disk in GB"
  type        = number
  default     = 30

}

variable "source_image_reference" {
  description = "The source image reference for the Virtual Machine"
  type        = map(string)
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

}

variable "cloud_init" {
  description = "Cloud-init configuration for the Virtual Machine"
  type        = string
  default     = ""
}

variable "enable_cloud_init" {
  description = "Enable cloud-init for the Virtual Machine"
  type        = bool
  default     = false

}



