output "vm_id" {
  description = "ID of the created VM"
  value       = yandex_compute_instance.vm.id
}

output "vm_name" {
  description = "Name of the created VM"
  value       = yandex_compute_instance.vm.name
}

output "vm_public_ip" {
  description = "Public IP address of the VM (if assigned)"
  value       = var.public_ip ? yandex_compute_instance.vm.network_interface[0].nat_ip_address : null
}

output "vm_private_ip" {
  description = "Private IP address of the VM"
  value       = yandex_compute_instance.vm.network_interface[0].ip_address
}

output "boot_disk_id" {
  description = "ID of the boot disk"
  value       = yandex_compute_disk.boot_disk.id
}

output "vm_fqdn" {
  description = "FQDN of the VM"
  value       = yandex_compute_instance.vm.fqdn
}

output "vm_status" {
  description = "Current status of the VM"
  value       = yandex_compute_instance.vm.status
}

output "vm_zone" {
  description = "Availability zone of the VM"
  value       = yandex_compute_instance.vm.zone
}