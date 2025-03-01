variable "vm_size" {
    type = string
    description = "The size of the VM"
}

variable "admin_username" {
    type = string
    description = "The username for the VM"
}

variable "admin_password" {
    type = string
    description = "The password for the VM"
}

variable "location" {
    type = string
    description = "The location/region for the resources"
}

variable "resource_group" {
    type = string 
    description = "The name of the resource group"
}

variable "env" {
    type = string
    description = "The environment for the resources"
}

variable "vnet_cidr" {
    type = string
    description = "The CIDR block for the VNet"
}

variable "public_subnet_cidr" {
    type = string
    description = "Value of the public subnet CIDR block"
}

variable "private_subnet_cidr" {
    type = string
    description = "Value of the private subnet CIDR block"
}