data "azurerm_subnet" "subnet" {
  for_each = var.vm_nic

  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name

}

data "azurerm_public_ip" "pip" {
  for_each = var.vm_nic

  name                = each.value.pip_name
  resource_group_name = each.value.rg_name

}

resource "azurerm_network_interface" "vm_nic" {
  for_each = var.vm_nic

  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {

    name                          = each.value.nic_ip_conf_name
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = data.azurerm_public_ip.pip[each.key].id

  }



}



