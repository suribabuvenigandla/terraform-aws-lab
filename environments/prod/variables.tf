variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.small"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "prod"
}
