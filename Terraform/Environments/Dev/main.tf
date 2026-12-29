module "vpc" {
  source = "../../Modules/VPC"

  cluster_name              = var.cluster_name
  vpc_cidr                  = var.vpc_cidr
  public_subnet_cidr_1      = var.public_subnet_cidr_1
  public_subnet_cidr_2      = var.public_subnet_cidr_2
  private_subnet_app_cidr_1 = var.private_subnet_app_cidr_1
  private_subnet_app_cidr_2 = var.private_subnet_app_cidr_2
  private_subnet_db_cidr_1  = var.private_subnet_db_cidr_1
  private_subnet_db_cidr_2  = var.private_subnet_db_cidr_2
  availability_zone_1       = var.availability_zone_1
  availability_zone_2       = var.availability_zone_2
}

module "eks" {
  source = "../../Modules/EKS"

  cluster_name                         = var.cluster_name
  cluster_version                      = var.cluster_version
  private_subnet_ids                   = module.vpc.private_app_subnet_ids
  cluster_endpoint_public_access_cidrs = var.cluster_endpoint_public_access_cidrs

  node_instance_types = ["t3.medium"]

  min_size     = 1
  desired_size = 2
  max_size     = 4

  tags = {
    Project     = "ecommerce-microservices"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

module "db" {
  source = "../../Modules/DB"

  name                          = "ecommerce-dev-postgres"
  database_name                 = var.db_database_name
  instance_class                = var.db_instance_class
  allocated_storage             = var.db_allocated_storage
  max_allocated_storage         = var.db_max_allocated_storage
  multi_az                      = var.db_multi_az
  vpc_id                        = module.vpc.vpc_id
  private_subnet_ids            = module.vpc.private_db_subnet_ids
  application_security_group_id = module.eks.cluster_security_group_id

  tags = {
    Project     = "ecommerce-microservices"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}