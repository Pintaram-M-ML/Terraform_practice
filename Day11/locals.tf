locals {
allowed_regions = ["East US", "West Europe", "Southeast Asia"]


tags = {
Environment = var.environment
ManagedBy = "terraform"
Project = "vmss-lb-assignment"
}


resource_prefix = "${var.name_prefix}-${lower(var.environment)}"


network = {
vnet_name = "${local.resource_prefix}-vnet"
app_subnet_name = "${local.resource_prefix}-subnet-app"
mgmt_subnet_name= "${local.resource_prefix}-subnet-mgmt"
}


vm_size_lookup = {
dev = "Standard_B1s"
stage = "Standard_B2s"
prod = "Standard_B2ms"
}


vm_size = lookup(local.vm_size_lookup, lower(var.environment), "Standard_B1s")
}