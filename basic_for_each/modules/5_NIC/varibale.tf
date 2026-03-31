variable "vm_nic" {

  type = map(object({

    nic_name         = string
    location         = string
    rg_name          = string
    nic_ip_conf_name = string

    subnet_name = string
    vnet_name   = string
    pip_name    = string



  }))

}

