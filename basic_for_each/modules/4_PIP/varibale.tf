variable "pip" {

  type = map(object({

    pip_name              = string
    rg_name               = string
    location              = string
    pip_allocation_method = string

  }))

}
