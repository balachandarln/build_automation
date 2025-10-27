resource "azurerm_network_security_group" "nsg1" {
  name                = var.nsgname
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location

  security_rule {
    name                       = "Allow-All-Inbound"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "*"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "s1nsgassoc" {
  count                     = length(var.subnetname)
  subnet_id                 = azurerm_subnet.s1[count.index].id
  network_security_group_id = azurerm_network_security_group.nsg1.id
}