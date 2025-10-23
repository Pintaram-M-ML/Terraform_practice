output "all_storage_account_name" {
  value = [for name in var.storage_account_name : name]
  description = "Name of the storage account"
}


