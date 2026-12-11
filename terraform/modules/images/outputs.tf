output "talos_image_ids" {
  description = "Talos image file ID per PVE node"
  value       = { for k, f in proxmox_download_file.talos : k => f.id }
}

output "ubuntu_image_ids" {
  description = "Ubuntu cloud image file ID per PVE node"
  value       = { for k, f in proxmox_download_file.ubuntu : k => f.id }
}