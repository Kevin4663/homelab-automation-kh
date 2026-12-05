resource "proxmox_virtual_environment_vm" "dev-server-1" {
  name = "dev-server-1"
  node_name = local.node_name
  vm_id = 999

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
    interface = "scsi0"
    size = 200
  }

  network_device {
    bridge = "vmbr0"
  }

  agent {
    enabled = var.agent_enabled
  }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}
