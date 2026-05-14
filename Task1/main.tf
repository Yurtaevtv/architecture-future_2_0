terraform {
  required_providers {
    yandex    = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.47.0"
    }
  }
}

provider "yandex" {
  zone      = var.zone
}

resource "yandex_vpc_network" "terraform_network" {
  name        = "terraform-network"
  description = "VPC network  environment"
  
  labels = {
    environment = var.environment
  }
}

resource "yandex_vpc_subnet" "terraform_subnet" {
  name           = "terraform-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.terraform_network.id
  v4_cidr_blocks = ["10.0.1.0/24"]
  
  labels = {
    environment = var.environment
  }
}

module "terraform_future" {
  source = "./modules/vm/"

  vm_name        = var.vm_name
  cpu_cores      = var.cpu_cores
  ram_gb         = var.ram_gb
  disk_size_gb   = var.disk_size_gb
  disk_type      = var.disk_type
  subnet_id      = yandex_vpc_subnet.terraform_subnet.id
  public_ip      = var.public_ip
  ssh_public_key = var.ssh_public_key
  environment    = var.environment
  zone      = var.zone
  
  labels = {
    cost-center = "development"
    team        = "devops"
  }
}