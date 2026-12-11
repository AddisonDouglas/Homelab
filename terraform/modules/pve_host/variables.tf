
variable "storage_pools" {
  description = "LVM-thin storages, keyed by PVE storage ID"
  type = map(object({
    volume_group = string
    thin_pool    = string
    nodes        = list(string)
    content      = list(string)
  }))
}