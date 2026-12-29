
variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Your public IP in CIDR format for SSH access"
  type        = string
}
