module "pve_host" {
  source = "./modules/pve_host"

  storage_pools = var.storage_pools
}

module "images" {
  source = "./modules/images"

  pve_nodes          = toset(keys(var.pve_nodes))
  talos_version      = var.talos_version
  talos_schematic_id = var.talos_schematic_id
}

module "talos_cluster" {
  source   = "./modules/talos_cluster"
  for_each = var.clusters

  cluster_name    = each.key
  nodes           = each.value.nodes
  talos_image_ids = module.images.talos_image_ids
  vm_datastores   = { for name, n in var.pve_nodes : name => n.vm_datastore }
  lan             = var.lan

  # Talos / Kubernetes
  vip                = each.value.vip
  kubernetes_version = each.value.kubernetes_version
  talos_version      = var.talos_version
  talos_schematic_id = var.talos_schematic_id

  # VMs need their datastore to exist first
  depends_on = [module.pve_host]
}
