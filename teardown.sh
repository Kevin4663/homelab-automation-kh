#!/bin/bash
set -euo pipefail

TF_DIR="./terraform"
echo "TF APPLY"
terraform -chdir="$TF_DIR" destroy -auto-approve
read -r -p "Press Enter to continue..."