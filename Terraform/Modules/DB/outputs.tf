output "address" {
  description = "Private DNS address of the PostgreSQL instance"
  value       = aws_db_instance.postgres.address
}

output "port" {
  description = "PostgreSQL port"
  value       = aws_db_instance.postgres.port
}

output "database_name" {
  description = "Initial database created on the instance"
  value       = aws_db_instance.postgres.db_name
}

output "master_user_secret_arn" {
  description = "Secrets Manager ARN containing the RDS master credentials"
  value       = aws_db_instance.postgres.master_user_secret[0].secret_arn
}

output "security_group_id" {
  description = "Security group attached to the RDS instance"
  value       = aws_security_group.database.id
}
