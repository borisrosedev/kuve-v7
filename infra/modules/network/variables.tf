variable "author" {
  type = string
}

variable "context" {
  type = string
}

variable "subnet_should_map_public_ip_on_launch" {
  type    = bool
  default = false
}

variable "subnets_count" {
  type = number
}

variable "subnet_availability_zones" {
  type        = list(string)
  description = "Availability zone IDs (e.g. euw3-az1), one per subnet, indexed by count."
}

variable "network_vpc_cird_ipv4" {
  type = string
}

variable "network_vpc_id" {
  type = string
}

variable "vpc_route_table" {
  type = string
}
