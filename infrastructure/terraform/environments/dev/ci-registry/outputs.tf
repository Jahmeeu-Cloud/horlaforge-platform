output "ecr_repository_name" {
  description = "Name of the HorlaForge sample application ECR repository."
  value       = aws_ecr_repository.sample_app.name
}

output "ecr_repository_url" {
  description = "URL of the HorlaForge sample application ECR repository."
  value       = aws_ecr_repository.sample_app.repository_url
}

output "ecr_repository_arn" {
  description = "ARN of the HorlaForge sample application ECR repository."
  value       = aws_ecr_repository.sample_app.arn
}

output "github_actions_role_arn" {
  description = "IAM role ARN assumed by the authorized GitHub Actions workflow."
  value       = aws_iam_role.github_actions_ecr.arn
}
