variable "enable_nlb" {
  description = "Toggle NLB creation (set to false on accounts restricted from ELBv2)"
  type        = bool
  default     = false
}

variable "vpc_id" {
  description = "VPC ID for the target group"
  type        = string
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs for the NLB"
  type        = list(string)
}

variable "target_instance_id" {
  description = "EC2 instance ID to register with the target group"
  type        = string
}

variable "app_port" {
  description = "Port on which the target receives traffic"
  type        = number
  default     = 80
}

variable "environment" {
  description = "Deployment environment (e.g., dev, prod)"
  type        = string
  default     = "dev"
}
