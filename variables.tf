variable "region" {
  type    = string
  default = "nyc1"
}

variable "wp_vm_count" {
  type    = number
  default = 2
  description = "Number of WordPress VMs to create"

  validation{
    condition     = var.wp_vm_count > 1
    error_message = "The number of WordPress VMs must be greater than 2."
  }
}

variable "vm_ssh_key" {
  type = string
  description = "DigitalOcean API token"
}