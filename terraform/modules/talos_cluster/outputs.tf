output "node_ips" {
  description = "LAN IP per node"
  value       = { for name, n in var.nodes : name => n.ip }
}
