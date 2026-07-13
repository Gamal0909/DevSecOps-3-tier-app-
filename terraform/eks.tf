module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = "devsecops-eks"
  kubernetes_version = "1.31"

  vpc_id                  = module.vpc.vpc_id
  subnet_ids              = module.vpc.private_subnets
  endpoint_public_access  = true
  endpoint_private_access = true

  # Core add-ons
  addons = {
    coredns = {
      most_recent = true
    }
    kube-proxy = {
      most_recent = true
    }
    vpc-cni = {
      most_recent = true
    }
  }

  # Managed node group
  eks_managed_node_groups = {
    general = {
      desired_size = 2
      min_size     = 1
      max_size     = 3

      instance_types  = ["t3.medium"]
      capacity_type   = "ON_DEMAND"
      enable_efa_only = false

      labels = {
        role = "general"
      }
    }
  }

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
}