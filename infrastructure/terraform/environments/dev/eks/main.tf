# ---------------------------------------------------------
# HorlaForge EKS Module - Development Cluster
# ---------------------------------------------------------

# CloudWatch log group for EKS control-plane logs
resource "aws_cloudwatch_log_group" "cluster" {
  name              = "/aws/eks/${var.cluster_name}/cluster"
  retention_in_days = 30

  tags = var.tags
}

# EKS Kubernetes control plane
resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  role_arn = var.cluster_role_arn
  version  = var.kubernetes_version

  # Kubernetes API endpoint configuration
  vpc_config {
    subnet_ids = var.subnet_ids

    endpoint_private_access = true
    endpoint_public_access  = true

    public_access_cidrs = var.public_access_cidrs
  }

  # EKS authentication and cluster creator access
  access_config {
    authentication_mode                         = "API_AND_CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = true
  }

  # Control-plane logging
  enabled_cluster_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  tags = var.tags

  # Ensure the log group exists before EKS enables logging.
  depends_on = [
    aws_cloudwatch_log_group.cluster
  ]
}

# ---------------------------------------------------------
# VPC CNI - EKS Pod Identity Association
# ---------------------------------------------------------

resource "aws_eks_pod_identity_association" "vpc_cni" {
  cluster_name    = aws_eks_cluster.this.name
  namespace       = "kube-system"
  service_account = "aws-node"
  role_arn        = var.vpc_cni_role_arn

  depends_on = [
    aws_eks_addon.pod_identity_agent
  ]
}

# ---------------------------------------------------------
# EKS Pod Identity Agent Add-on
# ---------------------------------------------------------

resource "aws_eks_addon" "pod_identity_agent" {
  cluster_name  = aws_eks_cluster.this.name
  addon_name    = "eks-pod-identity-agent"
  addon_version = "v1.5.0-eksbuild.3"

  depends_on = [
    aws_eks_cluster.this
  ]
}

# ---------------------------------------------------------
# AWS VPC CNI Managed Add-on
# ---------------------------------------------------------

resource "aws_eks_addon" "vpc_cni" {
  cluster_name                = aws_eks_cluster.this.name
  resolve_conflicts_on_create = "OVERWRITE"
  addon_name                  = "vpc-cni"
  addon_version               = "v1.22.4-eksbuild.14"

  depends_on = [
    aws_eks_addon.pod_identity_agent,
    aws_eks_pod_identity_association.vpc_cni
  ]
}

# ---------------------------------------------------------
# CoreDNS Managed Add-on
# ---------------------------------------------------------

resource "aws_eks_addon" "coredns" {
  cluster_name                = aws_eks_cluster.this.name
  resolve_conflicts_on_create = "OVERWRITE"
  addon_name                  = "coredns"
  addon_version               = "v1.14.7-eksbuild.35"


  depends_on = [
    aws_eks_addon.vpc_cni
  ]
}

# ---------------------------------------------------------
# kube-proxy Managed Add-on
# ---------------------------------------------------------

resource "aws_eks_addon" "kube_proxy" {
  cluster_name                = aws_eks_cluster.this.name
  resolve_conflicts_on_create = "OVERWRITE"
  addon_name                  = "kube-proxy"
  addon_version               = "v1.37.0-eksbuild.39"

  depends_on = [
    aws_eks_addon.vpc_cni
  ]
}
