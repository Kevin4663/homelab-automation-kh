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

variable "srv_lxc_ssh_public_key" {
  type = string
}

variable "additional_lxc_ssh_public_keys" {
  type    = list(string)
  default = []
}

locals {
  container_ssh_public_keys = concat([var.srv_lxc_ssh_public_key], var.additional_lxc_ssh_public_keys)
}

provider "proxmox" {
  endpoint  = var.proxmox_api_url
  api_token = "${var.terraform_proxmox_api_token_id}=${var.terraform_proxmox_api_token_secret}"
  insecure  = true
}
