variable "vm_size" {}
variable "admin_username" {}
variable "admin_password" {}
variable "location" {}
variable "resource_group" {}
variable "env" {}
variable "private_subnet_id" {
  description = "The ID of the private subnet"
  type        = string
}