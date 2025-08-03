variable "db_username" {
  type      = string
  sensitive = true
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_name" {
  type        = string
  description = "The name of the database to create."
  default     = "appdb"
}

variable "instance_class" {
  type        = string
  description = "The instance class for the RDS database."
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  type        = number
  description = "The allocated storage for the RDS database in GB."
  default     = 20
}

variable "engine" {
  type        = string
  description = "The database engine to use."
  default     = "postgres"
}

variable "engine_version" {
  type        = string
  description = "The version of the database engine to use."
  default     = "15"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs for the RDS subnet group."
}

variable "rds_security_group_id" {
  type        = string
  description = "Security group ID for RDS."
}