data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_instance" "app" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.security_group_ids

  metadata_options {
    http_tokens = "required"
  }

  user_data = <<-EOF
              #!/bin/bash
              dnf install -y python3
              echo "Healthy from $(hostname)" > /tmp/index.html
              nohup python3 -m http.server ${var.app_port} --directory /tmp &
              EOF

  tags = {
    Name        = "terraform-${var.environment}-demo-server"
    Environment = var.environment
    ManagedBy   = "Terraform"
    owner       = var.owner
  }
}
