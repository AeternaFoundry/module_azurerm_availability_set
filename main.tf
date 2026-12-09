resource "azurerm_availability_set" "availability_sets" {
  for_each = var.availability_sets

  location                     = each.value.location
  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  managed                      = each.value.managed
  platform_fault_domain_count  = each.value.platform_fault_domain_count
  platform_update_domain_count = each.value.platform_update_domain_count
  proximity_placement_group_id = each.value.proximity_placement_group_id
  tags                         = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

