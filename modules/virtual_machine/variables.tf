variable "vm_count" {
  description = "Number of VMs to create"
  type        = number
}

variable "vm_name_prefix" {
  description = "Prefix for VM names"
  type        = string
}

variable "custom_script" {
  description = "Custom script to run on each VM"
  type        = string
  default     = "https://fploadteststg.blob.core.windows.net/customscript/customscript.sh?sv=2022-11-02&ss=bfqt&srt=sco&sp=rwdlacupiytfx&se=2025-09-30T20:53:45Z&st=2024-11-14T12:53:45Z&spr=https&sig=AMm%2Fr6tw4exwT5daomlJyfiAnhJmU65jb%2BT4XL1GbDY%3D"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "network_interface_ids" {
  description = "List of network interface IDs"
  type        = list(string)
}
