output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_app_subnet_ids" {
  value = module.vpc.private_app_subnet_ids
}

output "private_db_subnet_ids" {
  value = module.vpc.private_db_subnet_ids
}

output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "eks_node_group_name" {
  value = module.eks.node_group_name
}

output "db_address" {
  description = "Private address of the PostgreSQL RDS instance"
  value       = module.db.address
}

output "db_port" {
  value = module.db.port
}

output "db_name" {
  value = module.db.database_name
}

output "db_master_user_secret_arn" {
  description = "Secrets Manager ARN for RDS master credentials"
  value       = module.db.master_user_secret_arn
}