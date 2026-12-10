# ---------------------------------------------------------
# HorlaForge EKS - Managed Worker Node Group
# ---------------------------------------------------------

resource "aws_eks_node_group" "workers" {
  cluster_name    = var.cluster_name
  node_group_name = "${var.cluster_name}-workers"
  node_role_arn   = var.node_role_arn

  # Place worker nodes in both private subnets.
  subnet_ids = var.subnet_ids

  # Compute configuration
  ami_type       = "AL2023_x86_64_STANDARD"
  capacity_type  = "ON_DEMAND"
  instance_types = ["t3.medium"]
  disk_size      = 30

  # Initial and permitted scaling capacity
  scaling_config {
    min_size     = 2
    desired_size = 2
    max_size     = 3
  }

  # Allow one node to be unavailable during updates.
  update_config {
    max_unavailable = 1
  }

  # Kubernetes labels assigned to worker nodes.
  labels = {
    Environment = "dev"
    NodeGroup   = "workers"
  }

  tags = var.tags

  # Ensure networking add-ons are ready before
  # creating worker nodes.
  depends_on = [
    aws_eks_addon.vpc_cni,
    aws_eks_addon.kube_proxy
  ]
}
