output "vm_ip" {
  value = try([for ip in flatten(proxmox_virtual_environment_vm.vm.ipv4_addresses) : ip if ip != "127.0.0.1"][0], "unknown")
}
