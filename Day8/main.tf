resource "azurerm_resource_group" "Ram" {
    name     = "Ram-resources"
    location = "Central India"
  
}

#creating the multple storage account using using count variable
resource "azurerm_storage_account" "example" {
  # for_each = var.storage_account_name
  # name =  each.value
  count                    = length(var.storage_account_name)
  name                     = var.storage_account_name[count.index]
  resource_group_name      = azurerm_resource_group.Ram.name
  location                 = azurerm_resource_group.Ram.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}


