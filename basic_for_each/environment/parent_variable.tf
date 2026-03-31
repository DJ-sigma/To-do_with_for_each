########  RG Variable   ###########

variable "rg_par" {

  type = map(object({
    name     = string
    location = string

  }))

}


########  VNET Variable   ###########


variable "vnet_par" {

  type = map(object({

    vnet_name           = string
    location            = string
    resource_group_name = string
    address_space       = list(string)


  }))

}


########  SUB-NET  Variable   ###########

variable "sub_net_par" {

  type = map(object({

    subnet_name    = string
    rg_name        = string
    vnet_name      = string
    subnet_address = list(string)
  }))


}


########  PUBLIC IP to NIC Variable   ###########

variable "pip_par" {

  type = map(object({

    pip_name              = string
    rg_name               = string
    location              = string
    pip_allocation_method = string

  }))

}


########   NIC Variable   ###########

variable "vm_nic_par" {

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

########   VM Variable   ###########

variable "test_vm_par" {

  type = map(object({

    vm_name  = string
    rg_name  = string
    location = string


    vm_login_id = string
    vm_login_pw = string


    nic_name = string



  }))

}
