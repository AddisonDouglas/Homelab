# All four storages were already registered in Proxmox before Terraform managed them
# (local-lvm/SSD-thin by the installer/user, nvme-pool/ssd-pool added by the user 2026-12).
# Import (rather than create) them so Terraform adopts them.
# Safe to delete this file after the first successful apply.

import {
  to = module.pve_host.proxmox_storage_lvmthin.this["local-lvm"]
  id = "local-lvm"
}

import {
  to = module.pve_host.proxmox_storage_lvmthin.this["SSD-thin"]
  id = "SSD-thin"
}

import {
  to = module.pve_host.proxmox_storage_lvmthin.this["nvme-pool"]
  id = "nvme-pool"
}

import {
  to = module.pve_host.proxmox_storage_lvmthin.this["ssd-pool"]
  id = "ssd-pool"
}
