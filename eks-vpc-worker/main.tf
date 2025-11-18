
module "vpc" {
  source               = "../modules/vpc"
  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  private_subnet_cidrs = var.private_subnet_cidrs
  public_subnet_cidrs  = var.public_subnet_cidrs
  nat_gateway_per_az   = var.nat_gateway_per_az
}

module "eks" {
  source                    = "../modules/eks"
  project_name              = var.project_name
  k8s_version               = var.k8s_version
  subnet_ids                = module.vpc.private_subnet_ids
  cluster_security_group_id = module.vpc.cluster_sg_id
  node_group                = var.node_group
  vpc_id                    = module.vpc.vpc_id
}

output "cluster_name" {
  value = module.eks.cluster_name
}

output "cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "cluster_ca" {
  value = module.eks.cluster_ca
}

output "alb_irsa_role_arn" {
  value = module.eks.alb_irsa_role_arn
}

output "autoscaler_irsa_role_arn" {
  value = module.eks.autoscaler_irsa_role_arn
}
