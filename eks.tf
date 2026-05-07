module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.20.0"

  # Cluster Name
  name               = local.name
  kubernetes_version = "1.30"

  endpoint_public_access = true

  # Networking
  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  # Addons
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

  # Managed Node Group Defaults
  # eks_managed_node_group_defaults = {
  #   instance_types = ["t3.small"]
  #   attach_cluster_primary_security_group= true
  # }
  # Managed Node Groups
  eks_managed_node_groups = {
    raj-cluster = {
      instance_types = ["t3.small"]

      min_size     = 2
      max_size     = 3
      desired_size = 2

      capacity_type = "SPOT"
    }
  }

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}