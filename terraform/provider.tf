terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
    }
  }
}

variable "proxmox_api_url" {
  type        = string
  description = ""
}

variable "proxmox_api_token_id" {
  type        = string
  sensitive   = true
  description = ""
}

variable "proxmox_api_token_secret" {
  type        = string
  sensitive   = true
  description = ""
}

provider "proxmox" {
  endpoint  = var.proxmox_api_url
  api_token = "${var.proxmox_api_token_id}=${var.proxmox_api_token_secret}"
  insecure  = true
}
