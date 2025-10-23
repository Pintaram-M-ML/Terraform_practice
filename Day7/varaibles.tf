variable "environment" {
  type = string
  description = "Envionment Value"
  default = "Ram"
}
variable "disk_storage" {
  type = number
  description = "Disk storage"
  default = 80
}
variable "is_delete" {
  type = bool
  description = "delete the OS disk after vm termination"
  default = true
}
variable "allowed_locations" {
    type = list(string)
    description = "list of allowed locations"
    default = [ "Central India", "North Europe" , "East US" ]
  
}
variable "resource_tag" {
    type = map(string)
    description = "resource tag"
    default = {
      "environment" = "devalue"
      managed_by   = "pintaram"
    }
  
}
# Tuple type
variable "network_config" {
  type        = tuple([string, string, number])
  description = "Network configuration (VNET address, subnet address, subnet mask)"
  default     = ["10.0.0.0/16", "10.0.2.0", 24]
}


variable "allowed_vm_sizes" {
  type        = list(string)
  description = "Allowed VM sizes"
  default     = ["Standard_B2s", "Standard_DS2_v2", "Standard_DS3_v2"]
}

variable "vm_config" {
  type = object({
    size         = string
    publisher    = string
    offer        = string
    sku          = string
    version      = string
  })
  description = "Virtual machine configuration"
  default = {
    size         = "Standard_DS1_v2"
    publisher    = "Canonical"
    offer        = "0001-com-ubuntu-server-jammy"
    sku          = "22_04-lts"
    version      = "latest"
  }
}