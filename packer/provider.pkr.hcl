packer {
  required_plugins {
    proxmox = {
      source  = "github.com/hashicorp/proxmox"
      version = ">= 1.2.0"
    }
  }
}

variable "proxmox_api_url" {
  type = string
}

variable "packer_proxmox_api_token_id" {
  type      = string
  sensitive = true
}

variable "packer_proxmox_api_token_secret" {
  type      = string
  sensitive = true
}

locals {
  proxmox_url                      = var.proxmox_api_url
  proxmox_username                 = var.packer_proxmox_api_token_id
  proxmox_token                    = var.packer_proxmox_api_token_secret
  proxmox_insecure_skip_tls_verify = true
}
