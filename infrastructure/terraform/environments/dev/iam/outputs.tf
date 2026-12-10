# ---------------------------------------------------------
# HorlaForge IAM Module - Outputs
# ---------------------------------------------------------

output "eks_cluster_role_arn" {
  description = "ARN of the EKS cluster IAM role."
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_cluster_role_name" {
  description = "Name of the EKS cluster IAM role."
  value       = aws_iam_role.eks_cluster.name
}

output "eks_node_role_arn" {
  description = "ARN of the EKS worker node IAM role."
  value       = aws_iam_role.eks_node.arn
}

output "eks_node_role_name" {
  description = "Name of the EKS worker node IAM role."
  value       = aws_iam_role.eks_node.name
}

# VPC CNI Pod Identity Role
output "vpc_cni_role_arn" {
  description = "ARN of the dedicated VPC CNI IAM role."
  value       = aws_iam_role.vpc_cni.arn
}

output "vpc_cni_role_name" {
  description = "Name of the dedicated VPC CNI IAM role."
  value       = aws_iam_role.vpc_cni.name
}
