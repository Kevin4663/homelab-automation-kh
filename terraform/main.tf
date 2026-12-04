data "proxmox_virtual_environment_vms" "all" {}

locals {
  available_vm_ids = [
    for vm_id in range(300, 400) : vm_id
    if !contains(
      [for vm in data.proxmox_virtual_environment_vms.all.vms : vm.vm_id],
      vm_id
    )
  ]
  next_available_vm_id = try(local.available_vm_ids[0], null)
}

resource "proxmox_virtual_environment_vm" "vm" {
  name      = "temp-vm"
  node_name = "kh313prox"
  vm_id     = local.next_available_vm_id

  clone {
    vm_id = 900
    full  = true
  }

  cpu {
    cores = 4
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 100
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
      error_message = "No available Proxmox VM IDs remain in the configured range 300-399."
    }
  }
}