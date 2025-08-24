resource "azurerm_linux_virtual_machine" "cp" {
  name                  = var.name
  resource_group_name   = var.resource_group
  location              = var.location
  size                  = var.size
  admin_username        = var.admin_username
  network_interface_ids = [var.nic_id]
  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }
  os_disk {
    name                 = var.os_disk_name
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    disk_size_gb         = var.disk_size_gp
  }
  source_image_reference {
    publisher = var.source_image_reference["publisher"]
    offer     = var.source_image_reference["offer"]
    sku       = var.source_image_reference["sku"]
    version   = var.source_image_reference["version"]
  }

  custom_data = var.enable_cloud_init ? base64encode(var.cloud_init) : null
}
