# resource "proxmox_virtual_environment_container" "test-lxc-1" {
#   node_name = "kh313prox"
#   vm_id = 800

#   unprivileged = true
#   features {
#     nesting = true
#   }

#   operating_system {
#     template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
#     type = "debian"
#   }

#   cpu {
#     cores = 1
#   }

#   memory {
#     dedicated = 1024
#     swap = 1024
#   }
  
#   disk {
#     datastore_id = "local-lvm"
#     size = 16
#   }

#   network_interface {
#     name = "eth0"
#   }

#   initialization {
#     hostname = "test-lxc-1"

#     user_account {
#       keys = local.container_ssh_public_keys
#     }

#     ip_config {
#       ipv4 {
#         address = "dhcp"
#       }
#     }
#   }
# }
# resource "proxmox_virtual_environment_container" "test-lxc-2" {
#   node_name = "kh313prox"
#   vm_id = 801

#   unprivileged = true
#   features {
#     nesting = true
#   }

#   operating_system {
#     template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
#     type = "debian"
#   }

#   cpu {
#     cores = 1
#   }

#   memory {
#     dedicated = 1024
#     swap = 1024
#   }
  
#   disk {
#     datastore_id = "local-lvm"
#     size = 16
#   }

#   network_interface {
#     name = "eth0"
#   }

#   initialization {
#     hostname = "test-lxc-2"

#     user_account {
#       keys = local.container_ssh_public_keys
#     }

#     ip_config {
#       ipv4 {
#         address = "dhcp"
#       }
#     }
#   }
# }
# resource "proxmox_virtual_environment_container" "test-lxc-3" {
#   node_name = "kh313prox"
#   vm_id = 802

#   unprivileged = true
#   features {
#     nesting = true
#   }

#   operating_system {
#     template_file_id = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
#     type = "debian"
#   }

#   cpu {
#     cores = 1
#   }

#   memory {
#     dedicated = 1024
#     swap = 1024
#   }
  
#   disk {
#     datastore_id = "local-lvm"
#     size = 16
#   }

#   network_interface {
#     name = "eth0"
#   }

#   initialization {
#     hostname = "test-lxc-3"

#     user_account {
#       keys = local.container_ssh_public_keys
#     }

#     ip_config {
#       ipv4 {
#         address = "dhcp"
#       }
#     }
#   }
# }