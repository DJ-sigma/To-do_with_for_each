variable "test_vm" {

  type = map(object({

    vm_name  = string
    rg_name  = string
    location = string


    vm_login_id = string
    vm_login_pw = string


    nic_name = string



  }))

}
