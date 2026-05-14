output "vm_public_ip" {
  description = "Public IP of dev VM"
  value       = module.terraform_future.vm_public_ip
}

output "vm_private_ip" {
  description = "Private IP of dev VM"
  value       = module.terraform_future.vm_private_ip
}

output "vm_id" {
  description = "VM ID"
  value       = module.terraform_future.vm_id
}

output "subnet_id" {
  description = "Created subnet ID"
  value       = yandex_vpc_subnet.terraform_subnet.id
}