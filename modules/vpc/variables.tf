variable "name" {
  description = "Name prefix applied to created resources."
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC."
  type        = string
}

variable "availability_zones" {
  description = "Availability zones used by the subnets."
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) >= 1
    error_message = "At least one availability zone is required."
  }
}

variable "public_subnets" {
  description = "Public subnet CIDR blocks, one per availability zone."
  type        = list(string)
}

variable "private_subnets" {
  description = "Private subnet CIDR blocks, one per availability zone."
  type        = list(string)
}

variable "enable_nat_gateway" {
  description = "Create one NAT gateway for private subnet egress. This incurs AWS charges."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to all supported resources."
  type        = map(string)
  default     = {}
}

