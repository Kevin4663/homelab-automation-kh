# Homelab Automation

Terraform provisions virtual machines and LXC containers on Proxmox. Ansible
contains playbooks for configuring Proxmox nodes and development servers.

## Requirements

- Terraform `1.17.3`
- Ansible
- Access to a Proxmox VE API endpoint and a token with the required permissions

## Configure Terraform

Create `terraform/terraform.auto.tfvars` with your Proxmox details and SSH public
key. 

```hcl
proxmox_api_url                    = "https://<proxmox-host>:8006/api2/json"
terraform_proxmox_api_token_id     = "<user>@pam!<token-name>"
terraform_proxmox_api_token_secret = "<token-secret>"
proxmox_node_name                  = "<proxmox-node-name>"

srv_lxc_ssh_public_key = "ssh-ed25519 <public-key> <comment>"

# Optional
additional_lxc_ssh_public_keys = []
agent_enabled                 = false
```


## Terraform workflow
`./deploy.sh` runs init, plan, and then an automatically approved apply. \
`./teardown.sh` runs `terraform destroy -auto-approve`; this is destructive and
may be blocked by lifecycle protections in the configuration.

`./teardown_guests.sh` uses a fixed list of targeted resource addresses that
does not match all the currently declared resources. 

## Ansible

The inventory is in `ansible/inventory.ini`. It defines logical groups of hosts
```sh
[group1]
192.168.1.1
192.168.1.2
192.168.1.3

[group2]
192.168.1.4
```

```sh
ansible group1 -m ping --user=root
ansible-playbook ansible/playbook.yml --user=root
```


## VM ID ranges

| Purpose | ID range |
| --- | ---: |
| Testing | `800–899` |
| Development | `900–999` |
| Containers | `1000–1999` |
| Virtual machines | `2000–2999` |
| Templates | `9000–9099` |
