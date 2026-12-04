terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.125.1"
    }
  }
  required_version = "1.17.2"
}

variable "proxmox_api_url" {
  type        = string
}

variable "terraform_proxmox_api_token_id" {
  type        = string
  sensitive   = true
}

variable "terraform_proxmox_api_token_secret" {
  type        = string
  sensitive   = true
}

variable "agent_enabled" {
  type        = bool
  default     = false
}

provider "proxmox" {
  endpoint  = var.proxmox_api_url
  api_token = "${var.terraform_proxmox_api_token_id}=${var.terraform_proxmox_api_token_secret}"
  insecure  = true
}

data "proxmox_virtual_environment_containers" "all" {}
data "proxmox_virtual_environment_vms" "all" {}

locals {
  CONTAINER_MIN = 1000
  CONTAINER_MAX = 2000
  VM_MIN = 2000
  VM_MAX = 3000

  used_ids = toset(concat(
    [for container in data.proxmox_virtual_environment_containers.all.containers : container.vm_id],
    [for vm in data.proxmox_virtual_environment_vms.all.vms : vm.vm_id]
  ))

  available_container_ids = [
    for container_id in range(local.CONTAINER_MIN, local.CONTAINER_MAX) : container_id
    if !contains(local.used_ids, container_id)
  ]

  available_vm_ids = [
    for vm_id in range(local.VM_MIN, local.VM_MAX) : vm_id
    if !contains(local.used_ids, vm_id)
  ]
  
  next_available_container_id = try(local.available_container_ids[0], null)
  next_available_vm_id        = try(local.available_vm_ids[0], null)
}
