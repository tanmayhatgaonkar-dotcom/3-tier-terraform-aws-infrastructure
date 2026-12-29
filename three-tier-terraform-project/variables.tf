
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "allowed_ssh_cidr" {
  description = "123.201.215.151/32"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "three-tier-project"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "registrationdb"
}

variable "db_username" {
  description = "Database master username"
  type        = string
  default     = "admin"
}

variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
}