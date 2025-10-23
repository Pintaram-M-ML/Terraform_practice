output "nsg_rule_names" {
  value = [for rule in azurerm_network_security_rule.nsg_rules : rule.name]
}

output "nsg_port" {
  value =[for rule in azurerm_network_security_rule.nsg_rules : rule.destination_port_range]
}

output "nsg_rule_priority" {
  value = [for rule in azurerm_network_security_rule.nsg_rules : rule.priority]
}


