variable "sub_net" {

  type = map(object({

    subnet_name    = string
    rg_name        = string
    vnet_name      = string
    subnet_address = list(string)
  }))


}
