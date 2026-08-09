resource "azurerm_storage_account" "storage_account" {
  for_each = var.sa
  name = each.value.name
  location = each.value.location
  resource_group_name = each.value.rg_name
  account_tier = each.value.account_tier
  account_replication_type = each.value.account_replication_type



}