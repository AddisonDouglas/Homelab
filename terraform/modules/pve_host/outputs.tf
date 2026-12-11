output "storage_ids" {
  value = keys(proxmox_storage_lvmthin.this)
}