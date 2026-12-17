output "talosconfig" {
  value     = module.talos.talosconfig
  sensitive = true
}

output "luks_passphrase" {
  value     = module.talos.luks_passphrase
  sensitive = true
}

output "node_ip" {
  description = "IP of the Talos node"
  value       = var.local_ip
}
