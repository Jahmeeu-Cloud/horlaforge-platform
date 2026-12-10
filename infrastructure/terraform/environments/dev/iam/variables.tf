# ---------------------------------------------------------
# HorlaForge IAM Module - Variables
# ---------------------------------------------------------

variable "name_prefix" {
  description = "Prefix used to name HorlaForge IAM resources."
  type        = string
}

variable "tags" {
  description = "Tags applied to IAM resources."
  type        = map(string)
  default     = {}
}
