output "node_ip" {
  description = "IPv4 address assigned to the VM by the libvirt network"
  value       = module.libvirt.ip
}
