resource "proxmox_virtual_environment_vm" "dev-server-1" {
  name          = "dev-server-1"
  node_name     = local.node_name
  vm_id         = 999
  scsi_hardware = "virtio-scsi-single"

  clone {
    vm_id = 9000
    full  = true
  }

  cpu {
    cores = 4
  }

  memory {
    dedicated = 8192
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 200
  }

  cdrom {
    file_id   = "none"
    interface = "ide2"
  }

  network_device {
    bridge = "vmbr0"
  }

  operating_system {
    type = "l26"
  }

  agent {
    enabled = var.agent_enabled
  }

  initialization {
    user_account {
      username = "kevin"
      keys = local.container_ssh_public_keys
    }

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  lifecycle {
    ignore_changes  = [clone]
    prevent_destroy = true
  }
}
