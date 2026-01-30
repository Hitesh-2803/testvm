resource "azurerm_network_interface" "revision-nic1" {
  name                = "revision-nic1231"
  location            = "japan east"
  resource_group_name = "revision-rg1"

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = "/subscriptions/b14a3699-29f5-4013-af1a-5ee5bcc0c511/resourceGroups/revision-rg1/providers/Microsoft.Network/virtualNetworks/revision-vnet1231/subnets/subnet1"
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = "/subscriptions/b14a3699-29f5-4013-af1a-5ee5bcc0c511/resourceGroups/revision-rg1/providers/Microsoft.Network/publicIPAddresses/revision-pip1231"
}
}

resource "azurerm_virtual_machine" "main1" {
  name                  = "revision-vm12311"
  location              = "japan east"
  resource_group_name   = "revision-rg1"
  network_interface_ids = ["/subscriptions/b14a3699-29f5-4013-af1a-5ee5bcc0c511/resourceGroups/revision-rg1/providers/Microsoft.Network/networkInterfaces/revision-nic1231"]
  vm_size               = "Standard_D2s_v3"

storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = "testadmin"
    admin_password = "Password1234"
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = {
    environment = "staging"
  }
}