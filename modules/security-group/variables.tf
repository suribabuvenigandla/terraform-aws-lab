variable "vpc_id" {
  description = "VPC ID for the Security Group"
  type        = string
}

variable "app_port" {
  description = "Application port"
  type        = number
  default     = 8080
}
