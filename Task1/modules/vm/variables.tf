variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "test"
}

variable "cpu_cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 2
}

variable "ram_gb" {
  description = "Amount of RAM in GB"
  type        = number
  default     = 4
}

variable "disk_size_gb" {
  description = "Size of boot disk in GB"
  type        = number
  default     = 20
}

variable "disk_type" {
  description = "Type of disk (network-hdd, network-ssd, network-ssd-nonreplicated)"
  type        = string
  default     = "network-ssd"
}

variable "subnet_id" {
  description = "ID of the subnet where VM will be placed"
  type        = string
}

variable "public_ip" {
  description = "Assign public IP address to VM"
  type        = bool
  default     = false
}

variable "ssh_public_key" {
  description = "SSH public key for VM access"
  type        = string
  sensitive   = true
}

variable "platform" {
  description = "Platform type for VM (standard-v1, standard-v2, standard-v3)"
  type        = string
  default     = "standard-v3"
}

variable "zone" {
  description = "Availability zone"
  type        = string
  default     = "ru-central1-a"
}

variable "environment" {
  description = "Environment name (dev/stage/prod)"
  type        = string
}

variable "labels" {
  description = "Labels to assign to VM"
  type        = map(string)
  default     = {}
}