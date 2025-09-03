

# ====================
# EKS Module
# ====================
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = ">= 21.0.0"

  # Argument names for v21+
  name               = var.cluster_name      # cluster name
  kubernetes_version = "1.30"

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  # Managed node group configuration (correct argument for v21+)
  eks_managed_node_groups = {
    flask-nodes = {
      instance_types  = ["t3.medium"]
      desired_size    = 1
      min_size        = 1
      max_size        = 2
    }
  }

  endpoint_public_access = true
  enable_cluster_creator_admin_permissions = true
}

resource "aws_ecr_repository" "flask_app" {
  name = "flask-app"
}

resource "aws_ecr_repository" "node_app" {
  name = "node-app"
}