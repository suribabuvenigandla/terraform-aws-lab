output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "instance_id" {
  description = "EC2 Instance ID"
  value       = module.ec2.instance_id
}

output "instance_private_ip" {
  description = "EC2 Private IP"
  value       = module.ec2.private_ip
}

output "nlb_dns_name" {
  description = "DNS endpoint to test the NLB"
  value       = module.nlb.nlb_dns_name
}

output "instance_public_ip" {
  description = "EC2 Public IP for direct validation"
  value       = module.ec2.public_ip
}
