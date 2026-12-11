# --- Proxmox connection -------------------------------------------------------

variable "proxmox_endpoint" {
  description = "Full PVE API URL, e.g. https://192.168.1.98:8006/"
  type        = string

  validation {
    condition     = can(regex("^https://", var.proxmox_endpoint))
    error_message = "proxmox_endpoint must be a full URL starting with https://"
  }
}

variable "proxmox_api_token" {
  description = "Full token string: user@realm!tokenid=uuid"
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^[^@]+@[^!]+![^=]+=.+$", var.proxmox_api_token))
    error_message = "proxmox_api_token must look like user@realm!tokenid=uuid (not just the uuid)."
  }
}

variable "proxmox_password" {
  description = "Root password used by the provider for SSH"
  type        = string
  sensitive   = true
}

# --- Physical hosts ------------------------------------------------------------

variable "pve_nodes" {
  description = "Proxmox nodes, keyed by node name"
  type = map(object({
    vm_datastore = string # storage ID (key of var.storage_pools) for VM OS disks
  }))
}

# --- Networks ------------------------------------------------------------------

variable "lan" {
  description = "Main LAN (vmbr0)"
  type = object({
    gateway     = string
    prefix      = number
    dns_servers = list(string)
  })
}


# --- Talos ---------------------------------------------------------------------

variable "talos_version" {
  description = "Talos Linux version without the leading 'v'"
  type        = string
}

variable "talos_schematic_id" {
  description = "64-character schematic ID from factory.talos.dev"
  type        = string
}

variable "clusters" {
  description = "Talos clusters, keyed by cluster name. Each node is control plane + worker."
  type = map(object({
    vip                = string # shared control-plane IP (Talos VIP), e.g. 192.168.1.100
    kubernetes_version = string # without the leading "v", e.g. 1.36.8
    nodes = map(object({
      node_name = string # PVE node to place the VM on (key of var.pve_nodes)
      vm_id     = number
      cores     = number
      memory    = number # MiB
      disk_size = number # GiB
      ip        = string # LAN IP, no prefix
    }))
  }))
}

# --- Host config -----------------------------------------------------------------

variable "storage_pools" {
  description = "LVM-thin storages registered in PVE, keyed by storage ID"
  type = map(object({
    volume_group = string
    thin_pool    = string
    nodes        = list(string)
    content      = optional(list(string), ["images", "rootdir"])
  }))
}
