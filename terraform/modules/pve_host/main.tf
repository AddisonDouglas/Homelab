# Host-level Proxmox config: storage definitions.
#
# Note: PVE storage config is cluster-wide (/etc/pve/storage.cfg). Each storage is
# one object with a `nodes` list saying which hosts actually have it.

resource "proxmox_storage_lvmthin" "this" {
  for_each = var.storage_pools

  id           = each.key
  volume_group = each.value.volume_group
  thin_pool    = each.value.thin_pool
  nodes        = each.value.nodes
  content      = each.value.content
}

