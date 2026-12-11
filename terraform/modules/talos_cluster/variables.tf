variable "cluster_name" {
  type = string
}

variable "nodes" {
  description = "Nodes of this cluster, keyed by VM name"
  type = map(object({
    node_name = string
    vm_id     = number
    cores     = number
    memory    = number
    disk_size = number
    ip        = string
  }))
}

variable "talos_image_ids" {
  description = "Talos image file ID per PVE node (from the images module)"
  type        = map(string)
}

variable "vm_datastores" {
  description = "VM disk datastore per PVE node"
  type        = map(string)
}

variable "lan" {
  type = object({
    gateway     = string
    prefix      = number
    dns_servers = list(string)
  })
}

variable "vip" {
  description = "Shared control-plane IP (Talos VIP). The Kubernetes API endpoint is https://<vip>:6443"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version without the leading 'v'"
  type        = string
}

variable "talos_version" {
  description = "Talos version without the leading 'v'"
  type        = string
}

variable "talos_schematic_id" {
  description = "Image Factory schematic ID; used to build the installer image name for upgrades"
  type        = string
}
