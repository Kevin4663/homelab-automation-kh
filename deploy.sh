#!/bin/bash
set -euo pipefail

TF_DIR="./terraform"
ANSIBLE_DIR="./ansible"
PACKER_DIR="./packer"
INVENTORY_FILE="${ANSIBLE_DIR}/inventory.ini"
PLAYBOOK="${ANSIBLE_DIR}/playbook.yml"
SSH_USER="kevin"
SSH_KEY="~/.ssh/id_ed25519"

echo "Deploying Resources with Terraform"

echo "TF INIT"
terraform -chdir="$TF_DIR" init 
read -r -p "Press Enter to continue..."

echo "TF PLAN" 
terraform -chdir="$TF_DIR" plan -input=false
read -r -p "Press Enter to continue..."

echo "TF APPLY"
terraform -chdir="$TF_DIR" apply -auto-approve
read -r -p "Press Enter to continue..."

