terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=3.47.0"
    }
  }
backend "azurerm" {
    resource_group_name   = "Terraform"
    storage_account_name  = "fploadteststg"
    container_name        = var.statecontainer
    key                   = "fpjmeter.tfstate"
    access_key            = "lGGhice3zhML/EPQOzhbNg1pH3l3gYlYpHCg6uUFMKpzwBJmjs5MJTbFUwU89ldFAwVgR64AGAH1+AStVuUgZw=="
  }
}

module "resource_group" {
  source              = "./modules/resource_group"
  resource_group_name = var.rgname
  location            = var.rglocation
}

module "virtual_network" {
  source              = "./modules/virtual_network"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
}

module "network_interface" {
  source              = "./modules/network_interface"
  vm_count            = var.linuxvmcount
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  subnet_id           = module.virtual_network.subnet_id
}

module "virtual_machine" {
  source              = "./modules/virtual_machine"
  vm_count            = var.linuxvmcount
  vm_name_prefix      = "loadtestvm"
  custom_script       = "https://fploadteststg.blob.core.windows.net/customscript/customscript.sh?sv=2022-11-02&ss=bfqt&srt=sco&sp=rwdlacupiytfx&se=2025-09-30T20:53:45Z&st=2024-11-14T12:53:45Z&spr=https&sig=AMm%2Fr6tw4exwT5daomlJyfiAnhJmU65jb%2BT4XL1GbDY%3D"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  network_interface_ids = module.network_interface.nic_ids
}
variable "rgname" {
  type        = string
  description = "The name of the resource group"
}

variable "rglocation" {
  type        = string
  description = "The location of the resource group"
}

variable "statecontainer" {
  type        = string
  description = "Name of container that is storing state file"
}

variable "linuxvmcount" {
  type        = string
  description = "no of VMs"
}