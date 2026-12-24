resource "aws_security_group" "app" {
  name        = "terraform-${var.environment}-app-sg"
  description = "Security group for application EC2 instances"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "terraform-${var.environment}-app-sg"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
resource "aws_vpc_security_group_ingress_rule" "app" {
  security_group_id = aws_security_group.app.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = var.app_port
  to_port     = var.app_port
  ip_protocol = "tcp"

  description = "Allow application traffic from VPC"
}
resource "aws_vpc_security_group_egress_rule" "all" {
  security_group_id = aws_security_group.app.id

  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"

  description = "Allow all outbound IPv4 traffic"
}
