output "privatezone-keyvault-name" {
  value = azurerm_private_dns_zone.keyvault.name
}

output "privatezone-keyvault-id" {
  value = azurerm_private_dns_zone.keyvault.id
}

output "rg-dnszones" {
  value = azurerm_resource_group.dnszones.name
}

output "afd-resource-group" {
  value = azurerm_cdn_frontdoor_profile.test-mta-sts.resource_group_name
}

output "whitefam-afd" {
  value = azurerm_cdn_frontdoor_profile.test-mta-sts.name
}
