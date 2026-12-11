variable "pve_nodes" {
  type = set(string)
}

variable "talos_version" {
  type = string
}

variable "talos_schematic_id" {
  type = string
}

variable "datastore_id" {
  description = "Storage that holds the images (must allow 'iso' content)"
  type        = string
  default     = "local"
}