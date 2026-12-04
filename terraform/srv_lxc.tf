resource "proxmox_virtual_environment_container" "container" {
  description = "Managed by Terraform"

  node_name = "kh313prox"
  vm_id     = local.next_available_container_id

  unprivileged = true
  features {
    nesting = true
  }

  initialization {
    hostname = "terraform-provider-proxmox-container"

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  network_interface {
    name = "eth0"
  }

  disk {
    datastore_id = "local-lvm"
    size         = 4
  }

  operating_system {
    template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
    type = "debian"
  }

  startup {
    order      = "3"
    up_delay   = "60"
    down_delay = "60"
  }

  lifecycle {
    precondition {
      condition     = local.next_available_container_id != null
      error_message = "No available container IDs remain in the configured range ${local.CONTAINER_MIN}-${local.CONTAINER_MAX}."
    }
  }
}
