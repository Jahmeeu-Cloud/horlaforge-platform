# ---------------------------------------------------------
# HorlaForge Development - IAM Module
# ---------------------------------------------------------

module "iam" {
  source = "./iam"

  name_prefix = "horlaforge-dev"

  tags = {
    Project     = "HorlaForge"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

# ---------------------------------------------------------
# HorlaForge Development - EKS Module
# ---------------------------------------------------------

module "eks" {
  source = "./eks"

  vpc_cni_role_arn = module.iam.vpc_cni_role_arn

  node_role_arn = module.iam.eks_node_role_arn

  cluster_name       = "horlaforge-dev"
  kubernetes_version = "1.37"

  depends_on = [module.iam]

  cluster_role_arn = module.iam.eks_cluster_role_arn

  subnet_ids = data.terraform_remote_state.shared.outputs.private_subnet_ids

  public_access_cidrs = [
    "143.105.113.210/32"
  ]

  tags = {
    Project     = "HorlaForge"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

# ---------------------------------------------------------
# HorlaForge Development - Container CI Registry
# ---------------------------------------------------------

module "ci_registry" {
  source = "./ci-registry"
}
