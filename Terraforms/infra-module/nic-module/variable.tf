variable "nic-name" {
  
}

variable "loc-name" {
  
}

variable "rg-name" {
  
}

variable "sub-id" {
  
}

variable "pip-id" {
    type = list(string)
  
}

variable "nic-count" {
  type = number
  default = 2
}