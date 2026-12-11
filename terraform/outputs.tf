output "talos_nodes" {
  description = "LAN IPs of the Talos nodes, per cluster"
  value       = { for name, c in module.talos_cluster : name => c.node_ips }
}