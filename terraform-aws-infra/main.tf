locals {
  name_prefix = var.name_prefix
}

module "vpc" {
  source         = "./modules/vpc"
  name           = local.name_prefix
  cidr           = var.vpc_cidr
  public_cidr_a    = var.public_subnet_cidr_a
  public_cidr_b    = var.public_subnet_cidr_b
  private_cidr_a   = var.private_subnet_cidr_a
  private_cidr_b   = var.private_subnet_cidr_b
  azs            = var.azs
  tags           = var.tags
}

module "ecr" {
  source = "./modules/ecr"
  name   = "${local.name_prefix}-app-repo"
  tags   = var.tags
}

module "eks" {
  source       = "./modules/eks"
  cluster_name = "${local.name_prefix}-eks"

  subnet_ids = concat(
    module.vpc.public_subnet_ids,
    module.vpc.private_subnet_ids
  )

  node_groups = var.node_groups
  tags        = var.tags
}
