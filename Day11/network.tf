resource "azurerm_virtual_network" "vnet" {
name = local.network.vnet_name
resource_group_name = azurerm_resource_group.rg.name
location = azurerm_resource_group.rg.location
address_space = [var.network_address_space]
tags = local.tags
}


resource "azurerm_subnet" "app" {
name = local.network.app_subnet_name
resource_group_name = azurerm_resource_group.rg.name
virtual_network_name = azurerm_virtual_network.vnet.name
address_prefixes = [var.application_subnet_prefix]
}


resource "azurerm_subnet" "mgmt" {
name = local.network.mgmt_subnet_name
resource_group_name = azurerm_resource_group.rg.name
virtual_network_name = azurerm_virtual_network.vnet.name
address_prefixes = [var.management_subnet_prefix]
}