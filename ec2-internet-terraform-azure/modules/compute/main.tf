resource "azurerm_network_interface" "nic" {
  name                = "${var.env}-nic"
  location            = var.location
  resource_group_name = var.resource_group

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.private_subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                = "${var.env}-vm"
  location            = var.location
  resource_group_name = var.resource_group
  network_interface_ids = [azurerm_network_interface.nic.id]
  size                = var.vm_size

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
  }

  admin_username = var.admin_username
  admin_password = var.admin_password
  disable_password_authentication = false
}
