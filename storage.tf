resource "azurerm_storage_account" "revisionstg12" {
  name                     = "revisionstg1"
  resource_group_name      = "revision-rg1"
  location                 = "japan east"
  account_tier             = "Standard"
  account_replication_type = "GRS"
}