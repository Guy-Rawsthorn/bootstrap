variable "libvirt_vm" {
  description = "Libvirt host and VM settings for the optional Talos VM"
  type = object({
    name       = optional(string, "homecloudlab")
    uri        = optional(string, "qemu:///system")
    pool       = optional(string, "default")
    network    = optional(string, "default")
    vcpus      = optional(number, 4)
    memory_mib = optional(number, 8192)
    disk_gb    = optional(number, 40)
  })
  default = {}
}

variable "image" {
  description = "Talos install image; keep this the same as tf/image"
  type        = string
  default     = "factory.talos.dev/metal-installer/376567988ad370138ad8b2698212367b8edcb69b5fd68c80be1f2ec7d603b4ba:v1.14.6"
}
