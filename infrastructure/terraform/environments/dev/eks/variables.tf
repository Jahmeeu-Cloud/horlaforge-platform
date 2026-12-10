# ---------------------------------------------------------
# HorlaForge EKS Module - Variables
# ---------------------------------------------------------

variable "cluster_name" {
  description = "Name of the HorlaForge EKS cluster."
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version for the EKS control plane."
  type        = string
}

variable "cluster_role_arn" {
  description = "IAM role ARN assumed by the EKS control plane."
  type        = string
}

variable "subnet_ids" {
  description = "Private subnet IDs used by the EKS cluster and managed worker nodes."
  type        = list(string)
}

variable "public_access_cidrs" {
  description = "IPv4 CIDR ranges allowed to access the public EKS API endpoint."
  type        = list(string)

  validation {
    condition = (
      length(var.public_access_cidrs) > 0 &&
      alltrue([
        for cidr in var.public_access_cidrs :
        can(cidrnetmask(cidr))
      ])
    )
    error_message = "Provide at least one valid IPv4 CIDR range for public API access."
  }
}

variable "tags" {
  description = "Tags applied to EKS resources."
  type        = map(string)
  default     = {}
}

variable "vpc_cni_role_arn" {
  description = "IAM role ARN used by the VPC CNI through EKS Pod Identity."
  type        = string
}

# ---------------------------------------------------------
# EKS Managed Worker Node Group
# ---------------------------------------------------------

variable "node_role_arn" {
  description = "IAM role ARN assumed by EKS managed worker nodes."
  type        = string
}
