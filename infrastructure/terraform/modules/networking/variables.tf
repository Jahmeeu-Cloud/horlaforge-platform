variable "name" {
  description = "Name prefix used for HorlaForge networking resources."
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the HorlaForge VPC."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "The VPC CIDR must be a valid IPv4 CIDR block."
  }
}

variable "availability_zone_ids" {
  description = "Exactly two AWS Availability Zone IDs used by the VPC."
  type        = list(string)

  validation {
    condition     = length(var.availability_zone_ids) == 2 && length(distinct(var.availability_zone_ids)) == 2
    error_message = "Exactly two unique Availability Zones must be provided."
  }
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the two public subnets, in Availability Zone order."
  type        = list(string)

  validation {
    condition = (
      length(var.public_subnet_cidrs) == 2 &&
      alltrue([
        for cidr in var.public_subnet_cidrs :
        can(cidrnetmask(cidr)) && try(tonumber(split("/", cidr)[1]) == 24, false)
      ])
    )
    error_message = "Provide exactly two valid IPv4 /24 public subnet CIDRs."
  }
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for the two private subnets, in Availability Zone order."
  type        = list(string)

  validation {
    condition = (
      length(var.private_subnet_cidrs) == 2 &&
      alltrue([
        for cidr in var.private_subnet_cidrs :
        can(cidrnetmask(cidr)) && try(tonumber(split("/", cidr)[1]) == 20, false)
      ])
    )
    error_message = "Provide exactly two valid IPv4 /20 private subnet CIDRs."
  }
}

variable "tags" {
  description = "Additional tags applied to networking resources."
  type        = map(string)
  default     = {}
}
