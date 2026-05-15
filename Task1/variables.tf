variable "environment" {
  description  = "Environment"
  type         = string
  sensitive    = true
}

variable "zone" {
  description = "Availability zone"
  type        = string
  default     = "ru-central1-a"
}

variable "vm_name" {
  description = "Name of the VM"
  type        = string
  default     = "dev-app-server"
}

variable "cpu_cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 2
}

variable "ram_gb" {
  description = "RAM in GB"
  type        = number
  default     = 4
}

variable "disk_size_gb" {
  description = "Boot disk size in GB"
  type        = number
  default     = 20
}

variable "disk_type" {
  description = "Disk type"
  type        = string
  default     = "network-hdd"
}

variable "platform" {
  description = "Platform id"
  type        = string
}

variable "subnet_id"{
  description = "Subnet id"
  type        = string
}

variable "public_ip" {
  description = "Assign public IP"
  type        = bool
  default     = true
}

variable "ssh_public_key" {
  description = "SSH public key"
  type        = string
  sensitive   = true
}