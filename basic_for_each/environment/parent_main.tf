module "rg" {
  source = "../modules/1_RG"
  rg     = var.rg_par

}

module "vnet" {
  depends_on = [module.rg]
  source     = "../modules/2_VNET"

  vnet = var.vnet_par

}

module "subnet" {
  depends_on = [module.vnet]

  source = "../modules/3_SUBNET"

  sub_net = var.sub_net_par

}

module "public_ip" {

depends_on = [ module.rg ]
source = "../modules/4_PIP"

pip = var.pip_par

  
}


module "nic" {
  
  depends_on = [ module.subnet,module.public_ip ]

source = "../modules/5_NIC"

vm_nic = var.vm_nic_par

}

module "vm" {
  depends_on = [ module.nic ]

  source = "../modules/6_VM"

  test_vm = var.test_vm_par

}