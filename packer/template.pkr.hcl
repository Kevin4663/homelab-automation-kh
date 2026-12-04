packer {
  required_plugins {
    proxmox = {
      source  = "github.com/hashicorp/proxmox"
      version = ">= 1.2.0"
    }
  }
}

variable "proxmox_api_url" {
  type        = string
}

variable "packer_proxmox_api_token_id" {
  type        = string
  sensitive   = true
}

variable "packer_proxmox_api_token_secret" {
  type        = string
  sensitive   = true
}


source "proxmox-iso" "temp-VM1" {
    proxmox_url = "${var.proxmox_api_url}"
    username = "${var.packer_proxmox_api_token_id}"
    token = "${var.packer_proxmox_api_token_secret}"
    insecure_skip_tls_verify = true

    node = "kh313prox"
    vm_id = "901"
    vm_name = "temp-vm1"
    template_description = "Ubuntu Test VM"

    # local iso 
    boot_iso {
        type = "scsi"
        iso_file = "local:iso/ubuntu-26.04-live-server-amd64.iso"
        unmount = true
    }

    qemu_agent = true

    scsi_controller = "virtio-scsi-pci"

    disks {
        disk_size = "20G"
        format = "qcow2"
        storage_pool = "local-lvm"
        type = "scsi"
    }

    cores = "1"

    memory = "2048"

    network_adapters {
        model = "virtio"
        bridge = "vmbr0"
        firewall = "false"
    }

    cloud_init = true
    cloud_init_storage_pool = "local-lvm"

    boot_command = [
        "<esc><wait><esc><wait>",
        "<f6><wait><esc><wait>",
        "<bs><bs><bs><bs><bs>",
        "autoinstall ds=nocloud-net;s=http://{{ .HTTPIP }}:{{ .HTTPPort }}/",
        "--- <enter>"
    ]

    http_directory = "http"

    boot = "c"
    boot_wait = "5s"

    ssh_username = "kevin"

    ssh_private_key_file = "~/.ssh/id_ed25519"

    ssh_timeout = "20m"
}

build {
  sources = ["source.proxmox-iso.temp-VM1"]
}
