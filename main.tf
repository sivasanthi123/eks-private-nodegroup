module "vpc" {
    source = "./modules/vpc"
    vpc_cidr = var.vpc_cidr
    az_count = 2

}

module "eks" {
    source = "./modules/eks"
    cluster_name = var.cluster_name
    vpc_id = module.vpc.vpc_id
    private_subnet_ids = module.vpc.private_subnet_ids
    public_subnet_ids = module.vpc.public_subnet_ids
}

module "nodegroup" {
    source = "./modules/nodegroup"
    cluster_name = module.eks.cluster_name
    cluster_endpoint = module.eks.cluster_endpoint
    cluster_ca_data = module.eks.cluster_certificate_authority_data
    node_role_arn = module.eks.node_role_arn
    subnet_ids = module.vpc.private_subnet_ids
}
