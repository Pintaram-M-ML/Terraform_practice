variable "environment" {
description = "Azure region to deploy into"
type = string
default = "Southeast Asia"


validation {
condition = contains(["East US", "West Europe", "Southeast Asia"], var.region)
error_message = "region must be one of: East US, West Europe, Southeast Asia"
}
}


variable "name_prefix" {
description = "Resource name prefix"
type = string
default = "tfvmss"
}


variable "instance_count" {
description = "Initial instance count for VMSS"
type = number
default = 2
}


variable "network_address_space" {
description = "VNet address space"
type = string
default = "10.0.0.0/16"
}


variable "application_subnet_prefix" {
description = "Application subnet CIDR"
type = string
default = "10.0.1.0/24"
}


variable "management_subnet_prefix" {
description = "Management subnet CIDR"
type = string
default = "10.0.2.0/24"
}


variable "admin_username" {
description = "Admin username for VMSS instances"
type = string
default = "azureuser"
}


variable "admin_ssh_key" {
description = "Public SSH key for admin user (recommended)"
type = string
default = ""
}