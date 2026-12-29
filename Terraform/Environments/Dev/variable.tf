variable "aws_region" {
  type        = string
  default     = "ap-southeast-2"
  description = "AWS region for the Dev environment"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
  description = "CIDR block for the VPC"
}

variable "public_subnet_cidr_1" {
  type        = string
  default     = "10.0.1.0/24"
  description = "CIDR block for the public subnet"
}

variable "public_subnet_cidr_2" {
  type        = string
  default     = "10.0.2.0/24"
  description = "CIDR block for the public subnet"
}

variable "private_subnet_app_cidr_1" {
  type        = string
  default     = "10.0.3.0/24"
  description = "CIDR block for the private app subnet"
}

variable "private_subnet_app_cidr_2" {
  type        = string
  default     = "10.0.4.0/24"
  description = "CIDR block for the private app subnet"
}

variable "private_subnet_db_cidr_1" {
  type        = string
  default     = "10.0.5.0/24"
  description = "CIDR block for the private database subnet"
}

variable "private_subnet_db_cidr_2" {
  type        = string
  default     = "10.0.6.0/24"
  description = "CIDR block for the private database subnet"
}

variable "availability_zone_1" {
  type        = string
  default     = "ap-southeast-2a"
  description = "Availability zone for the first set of subnets"
}

variable "availability_zone_2" {
  type        = string
  default     = "ap-southeast-2b"
  description = "Availability zone for the second set of subnets"
}

variable "cluster_name" {
  type    = string
  default = "ecommerce-eks"
}

variable "cluster_version" {
  type        = string
  description = "Supported Kubernetes version for EKS"
}

variable "cluster_endpoint_public_access_cidrs" {
  type        = list(string)
  description = "Specific IPv4 CIDR ranges allowed to reach the public EKS API endpoint"

  validation {
    condition = length(var.cluster_endpoint_public_access_cidrs) > 0 && alltrue([
      for cidr in var.cluster_endpoint_public_access_cidrs : cidr != "0.0.0.0/0"
    ])
    error_message = "Provide at least one restricted CIDR; 0.0.0.0/0 is not allowed."
  }
}

variable "db_database_name" {
  type        = string
  description = "Initial PostgreSQL database name"
  default     = "ecommerce"
}

variable "db_instance_class" {
  type        = string
  description = "RDS PostgreSQL instance class"
  default     = "db.t4g.micro"
}

variable "db_allocated_storage" {
  type        = number
  description = "Initial RDS storage in GiB"
  default     = 20
}

variable "db_max_allocated_storage" {
  type        = number
  description = "Maximum autoscaled RDS storage in GiB"
  default     = 100
}

variable "db_multi_az" {
  type        = bool
  description = "Enable a standby RDS instance in another Availability Zone"
  default     = false
}