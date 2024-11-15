resource "azurerm_virtual_machine" "vm" {
  count                = var.vm_count
  name                 = "${var.vm_name_prefix}-${count.index}"
  location             = var.location
  resource_group_name  = var.resource_group_name
  network_interface_ids = [element(var.network_interface_ids, count.index)]
  vm_size              = "Standard_D16ads_v5"

  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts-gen2"
    version   = "latest"
  }

  storage_os_disk {
    name              = "osdisk-${count.index}"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }

  os_profile {
    computer_name  = "${var.vm_name_prefix}-${count.index}"
    admin_username = "adminuser"
    admin_password = "Password1234!"
  }

  os_profile_linux_config {
    disable_password_authentication = false
  }

  tags = {
    environment = "loadtest"
  }
}

resource "time_sleep" "wait_30_seconds" {
  depends_on = [azurerm_virtual_machine.vm]
  create_duration = "120s"
}

resource "azurerm_virtual_machine_extension" "custom_script" {
  count               = var.vm_count
  name                = "customScriptExtension"
  virtual_machine_id  = azurerm_virtual_machine.vm[count.index].id
  publisher           = "Microsoft.Azure.Extensions"
  type                = "CustomScript"
  type_handler_version = "2.1"

  settings = <<SETTINGS
    {
      "fileUris": ["${var.custom_script}"],
      "commandToExecute": "sh ./customscript.sh"
    }
  SETTINGS
}
