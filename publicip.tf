resource "azurerm_public_ip" "revision-pip1" {
  name                = "revision-pip1231"
  resource_group_name = "revision-rg1"
  location            = "japan east"
  allocation_method   = "Static"

}