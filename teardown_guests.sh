#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

terraform -chdir="$SCRIPT_DIR/terraform" destroy \
  -target=proxmox_virtual_environment_container.test_lxc-1 \
  -target=proxmox_virtual_environment_container.test_lxc-2 \
  -target=proxmox_virtual_environment_container.test_lxc-3 \
  -target=proxmox_virtual_environment_container.lxc-iac-1 \
  -target=proxmox_virtual_environment_container.lxc-tailscale-1 \
  -target=proxmox_virtual_environment_container.lxc-crafty-1