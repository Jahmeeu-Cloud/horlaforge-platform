variable "repository_name" {
  description = "Name of the private Amazon ECR repository."
  type        = string
  default     = "horlaforge-sample-app"
}

variable "github_owner" {
  description = "GitHub organization or user that owns the source repository."
  type        = string
  default     = "Jahmeeu-Cloud"
}

variable "github_repository" {
  description = "GitHub repository allowed to publish container images."
  type        = string
  default     = "horlaforge-gitops"
}

variable "github_branch" {
  description = "Git branch allowed to assume the publishing role."
  type        = string
  default     = "main"
}

variable "image_retention_count" {
  description = "Number of recent container images to retain in ECR."
  type        = number
  default     = 20

  validation {
    condition     = var.image_retention_count >= 1
    error_message = "Image retention count must be at least 1."
  }
}
