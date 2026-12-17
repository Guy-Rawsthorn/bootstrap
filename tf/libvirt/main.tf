terraform {
  required_providers {
    libvirt = {
      source  = "dmacvicar/libvirt"
      version = "~> 0.9"
    }
  }
}

provider "libvirt" {
  uri = var.libvirt_vm.uri
}

module "libvirt" {
  source     = "../modules/libvirt"
  name       = var.libvirt_vm.name
  pool       = var.libvirt_vm.pool
  network    = var.libvirt_vm.network
  vcpus      = var.libvirt_vm.vcpus
  memory_mib = var.libvirt_vm.memory_mib
  disk_gb    = var.libvirt_vm.disk_gb
  image      = var.image
}
