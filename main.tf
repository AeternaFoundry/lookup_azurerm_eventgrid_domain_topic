data "azurerm_eventgrid_domain_topic" "eventgrid_domain_topic_lookup" {
  for_each = var.eventgrid_domain_topic_lookup

  domain_name         = each.value.domain_name
  name                = each.value.name
  resource_group_name = each.value.resource_group_name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

