variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
  description = "cidr for vpc"
}
variable "private_subnet_cidr" {
  type = string
  default = "10.0.1.0/24"
  description = "IP range for private subnet"
}
variable "public_subnet_cidr" {
  type = string
  default = "10.0.2.0/24"
  description = "IP range for public subnet"
}
variable "ssh-allowed-ip" {
  type = string
  default = "0.0.0.0/0"
}