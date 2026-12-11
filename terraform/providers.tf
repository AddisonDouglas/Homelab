provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = true # PVE uses its self-signed cert

  # bpg uses SSH for a few operations the API can't do (e.g. some disk imports).
  # TODO: switch to key auth instead of the root password.
  ssh {
    agent    = true
    username = "root"
    password = var.proxmox_password
  }
}
