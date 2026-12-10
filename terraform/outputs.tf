output "hypervisor_names" {
  description = "List of available Proxmox nodes"
  value       = data.proxmox_virtual_environment_nodes.hypervisors.names
}