variable "name" {
  type        = string
  description = "Unique RDS instance identifier"
}

variable "database_name" {
  type        = string
  description = "Initial PostgreSQL database created with the RDS instance"
  default     = "ecommerce"
}

variable "master_username" {
  type        = string
  description = "RDS master username; its password is managed by AWS Secrets Manager"
  default     = "ecommerce_admin"
}

variable "vpc_id" {
  type        = string
  description = "VPC in which to create the database security group"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private database subnet IDs in separate Availability Zones"

  validation {
    condition     = length(var.private_subnet_ids) >= 2
    error_message = "Provide at least two private database subnets."
  }
}

variable "application_security_group_id" {
  type        = string
  description = "EKS security group allowed to connect to PostgreSQL"
}

variable "instance_class" {
  type        = string
  description = "RDS instance class"
  default     = "db.t4g.micro"
}

variable "allocated_storage" {
  type        = number
  description = "Initial database storage in GiB"
  default     = 20
}

variable "max_allocated_storage" {
  type        = number
  description = "Maximum autoscaled database storage in GiB"
  default     = 100
}

variable "multi_az" {
  type        = bool
  description = "Whether to deploy a standby database in another Availability Zone"
  default     = false
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to database resources"
  default     = {}
}
