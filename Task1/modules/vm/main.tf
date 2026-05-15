terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

resource "yandex_compute_disk" "boot_disk" {
  name     = "${var.vm_name}-boot-disk"
  type     = var.disk_type
  size     = var.disk_size_gb
  zone     = var.zone
  
  labels = merge(var.labels, {
    environment = var.environment
    disk-type   = "boot"
  })
}

resource "yandex_compute_instance" "vm" {
  name        = var.vm_name
  platform_id = var.platform
  zone        = var.zone
  
  labels = merge(var.labels, {
    environment = var.environment
    managed-by  = "terraform"
  })
  
  resources {
    cores  = var.cpu_cores
    memory = var.ram_gb
  }
  
  boot_disk {
    disk_id = yandex_compute_disk.boot_disk.id
  }
  
  network_interface {
    subnet_id = var.subnet_id
    nat       = var.public_ip
  }
  
  metadata = {
    ssh-keys = "ubuntu:${var.ssh_public_key}"
    user-data = <<-EOF
      #cloud-config
      packages:
        - htop
        - git
        - curl
      runcmd:
        - echo "VM ${var.vm_name} created on ${var.environment}" > /etc/motd
    EOF
  }
  
  scheduling_policy {
    preemptible = var.environment == "dev" ? true : false
  }
}
