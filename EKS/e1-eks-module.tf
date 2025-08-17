module "eks_managed_node_group" {
  source = "terraform-aws-modules/eks/aws//modules/eks-managed-node-group"

  name            = "Eks Managed Node Group"
  cluster_name    = "my-cluster"

  subnet_ids = var.vpc_public_subnets

  // The following variables are necessary if you decide to use the module outside of the parent EKS module context.
  // Without it, the security groups of the nodes are empty and thus won't join the cluster.
  cluster_primary_security_group_id = aws_security_group.eks_service_sg.id
  vpc_security_group_ids            = [aws_security_group.eks_service_sg.id]


  min_size     = 1
  max_size     = 10
  desired_size = 1

  instance_types = ["t2.micro"]
  capacity_type  = "ON_DEMAND"

  labels = {
    Environment = "test"
    GithubRepo  = "terraform-aws-eks"
    GithubOrg   = "terraform-aws-modules"
  }

  taints = {
    dedicated = {
      key    = "dedicated"
      value  = "gpuGroup"
      effect = "NO_SCHEDULE"
    }
  }

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
}