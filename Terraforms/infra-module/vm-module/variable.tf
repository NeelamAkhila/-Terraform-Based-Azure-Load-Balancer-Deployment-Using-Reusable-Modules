
variable "vm-name" {
  description = "Virtual Machine name"
  type        = string
}

variable "rg-name" {
  description = "Resource Group name"
  type        = string
}

variable "loc-name" {
  description = "Azure region"
  type        = string
}

variable "vm-count" {
  description = "Number of Virtual Machines"
  type        = number
  default     = 2
}

variable "nic-id" {
  description = "List of Network Interface IDs"
  type        = list(string)
}




