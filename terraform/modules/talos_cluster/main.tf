# One Talos cluster: the VMs for now. Talos machine config + bootstrap get added here next.

resource "proxmox_virtual_environment_vm" "node" {
  for_each = var.nodes

  name            = each.key
  node_name       = each.value.node_name
  vm_id           = each.value.vm_id
  tags            = ["talos", var.cluster_name]
  on_boot         = true
  stop_on_destroy = true

  agent {
    enabled = true # qemu-guest-agent is baked into the Talos schematic
  }

  cpu {
    cores = each.value.cores
    type  = "host"
  }

  memory {
    dedicated = each.value.memory
  }

  disk {
    datastore_id = var.vm_datastores[each.value.node_name]
    file_id      = var.talos_image_ids[each.value.node_name]
    interface    = "scsi0"
    size         = each.value.disk_size
    discard      = "on"
    ssd          = true
  }

  # Single NIC on the LAN (K8s traffic and NFS/S3 to the NAS)
  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  # Static IP via cloud-init; the Talos nocloud image reads this network config.
  initialization {
    datastore_id = var.vm_datastores[each.value.node_name]

    ip_config {
      ipv4 {
        address = "${each.value.ip}/${var.lan.prefix}"
        gateway = var.lan.gateway
      }
    }

    dns {
      servers = var.lan.dns_servers
    }
  }

  operating_system {
    type = "l26"
  }
}
