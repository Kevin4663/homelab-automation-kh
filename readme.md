# Learning IAC for Homelab automation 

## TERMINAL COMMANDS

### Terraform Commands
`terraform init`\
`terraform plan`\
`terraform apply`

### Container SSH access
Add your SSH public keys to `terraform/creds.auto.tfvars`:

```hcl
srv_lxc_ssh_public_key = "ssh-ed25519 FIRST_PUBLIC_KEY"
additional_lxc_ssh_public_keys = [
  "ssh-ed25519 SECOND_PUBLIC_KEY",
  "ssh-ed25519 THIRD_PUBLIC_KEY",
]
```

Terraform loads this file automatically. Use the contents of your `.pub` file,
not the private key. The additional keys list is optional.
Use the corresponding private key to connect as `root` to the service and test
containers. The key is configured at container creation; review the plan for
any replacements before applying it to existing containers.

### Teardown
Run `./teardown_guests.sh` to destroy the six containers currently in Terraform
state, without targeting VM 999 or templates. Review the Terraform plan before
confirming; dependencies can cause additional resources to be included. The
targets are a snapshot and must be updated if the managed resources change.
A later `terraform apply` can recreate resources still in the configuration.

### ansible Commands
ansible devservers -m ping --user=kevin
ansible-playbook dev_onboard.yml --user=kevin


## VM_ID RANGES
Testing: 800-899
Dev: 900-999
Containers: 1000-1999
VMS: 2000-2999
Templates: 9000-9099

