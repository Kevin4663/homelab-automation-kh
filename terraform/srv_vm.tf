resource "proxmox_virtual_environment_vm" "vm" {
  name      = "temp-vm"
  node_name = "kh313prox"
  vm_id     = local.next_available_vm_id

  clone {
    vm_id = 900
    full  = true
  }

  cpu {
    cores = 1
  }

  memory {
    dedicated = 1024
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 16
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

  lifecycle {
    precondition {
      condition     = local.next_available_vm_id != null
      error_message = "No available Proxmox VM IDs remain in the configured range ${local.VM_MIN}-${local.VM_MAX}."
    }
  }
}