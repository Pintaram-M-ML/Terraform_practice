resource "azurerm_resource_group" "Ram" {
    name     = "Ram-sita-resources"
    location = "Central India"
  
}

#creating the multple storage account using using count variable
resource "azurerm_storage_account" "example" {
    name = "ramstorageaccount03"
  resource_group_name      = azurerm_resource_group.Ram.name
  location                 = azurerm_resource_group.Ram.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  # creating the ignore changes block
  lifecycle {
   ignore_changes         = [ name, tags ]
  }
}




