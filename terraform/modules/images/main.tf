# Downloads OS images onto every PVE node's `local` storage so VMs can import them.
resource "proxmox_download_file" "talos" {
  for_each = var.pve_nodes

  content_type            = "iso"
  datastore_id            = var.datastore_id
  node_name               = each.key
  url                     = "https://factory.talos.dev/image/${var.talos_schematic_id}/v${var.talos_version}/nocloud-amd64.raw.zst"
  decompression_algorithm = "zst"
  file_name               = "talos-v${var.talos_version}-nocloud-amd64.img"
}

# For the standalone VMs (WoW, later Mailcow). Not used by anything yet.
resource "proxmox_download_file" "ubuntu" {
  for_each = var.pve_nodes

  content_type = "iso"
  datastore_id = var.datastore_id
  node_name    = each.key
  url          = "https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img"
  file_name    = "noble-server-cloudimg-amd64.img"
}


