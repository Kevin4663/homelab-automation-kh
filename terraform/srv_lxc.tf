resource "proxmox_virtual_environment_container" "lxc-iac-1" {
  node_name = "kh313prox"
  vm_id = 1000

  unprivileged = true
  features {
    nesting = true
  }

  operating_system {
    template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
    type = "debian"
  }

  cpu {
    cores = 1
  }

  memory {
    dedicated = 1024
    swap = 1024
  }
  
  disk {
    datastore_id = "local-lvm"
    size = 16
  }

  network_interface {
    name = "eth0"
  }

  initialization {
    hostname = "srv-iac-control-1"

    user_account {
      keys = local.container_ssh_public_keys
    }

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}

resource "proxmox_virtual_environment_container" "lxc-tailscale-1" {
  node_name = "kh313prox"
  vm_id = 1001

  unprivileged = true
  features {
    nesting = true
  }

  operating_system {
    template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
    type = "debian"
  }

  cpu {
    cores = 1
  }

  memory {
    dedicated = 1024
    swap = 1024
  }
  
  disk {
    datastore_id = "local-lvm"
    size = 16
  }

  network_interface {
    name = "eth0"
  }

  initialization {
    hostname = "srv-tailscale-1"

    user_account {
      keys = local.container_ssh_public_keys
    }

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}

resource "proxmox_virtual_environment_container" "lxc-crafty-1" {
  node_name = "kh313prox"
  vm_id = 1002

  unprivileged = true
  features {
    nesting = true
  }

  operating_system {
    template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
    type = "debian"
  }

  cpu {
    cores = 4
  }

  memory {
    dedicated = 12288
    swap = 2048
  }
  
  disk {
    datastore_id = "local-lvm"
    size = 50
  }

  network_interface {
    name = "eth0"
  }

  initialization {
    hostname = "srv-crafty-1"

    user_account {
      keys = local.container_ssh_public_keys
    }

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}
