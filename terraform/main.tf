resource "proxmox_virtual_environment_vm" "vm" {
    name = "temp-vm"
    node_name = "kh313prox"
    vm_id = 200

    clone {
      vm_id = 900
      full = true
    }

    cpu {
      cores = 4
    }

    memory {
      dedicated = 4096
    }

    disk {
      datastore_id = "local-lvm"
      interface = "scsi0"
      size = 100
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