locals {
  ssh_public_key = file("${path.root}/id_ed25519.pub")
}

data "local_file" "cloud_init" {
  filename = "${path.root}/scripts/install-nginx.sh"
}

module "network" {
  source          = "./modules/network"
  resource_group  = var.resource_group
  location        = var.location
  vnet_name       = "${var.environment}-vnet"
  address_space   = var.address_space
  subnet_name     = "${var.environment}-subnet"
  subnet_prefix   = var.subnet_prefix
  nsg_name        = "${var.environment}-nsg"
  public_ip_name  = "${var.environment}-pip-cp-node"
  nic_name        = "${var.environment}-nic-cp-node"
  open_http_https = var.open_http_https
}

module "compute" {
  source            = "./modules/compute"
  resource_group    = var.resource_group
  location          = var.location
  name              = "${var.environment}-vm-cp-node"
  nic_id            = module.network.nic_id
  admin_username    = var.admin_username
  size              = var.vm_size
  disk_size_gp      = var.disk_size_gb
  ssh_public_key    = local.ssh_public_key
  os_disk_name      = "${var.environment}-osdisk-cp-node"
  cloud_init        = data.local_file.cloud_init.content
  enable_cloud_init = true
}
