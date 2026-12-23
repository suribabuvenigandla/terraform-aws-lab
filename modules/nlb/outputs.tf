output "nlb_dns_name" {
  description = "DNS name of the Network Load Balancer"
  value       = var.enable_nlb ? aws_lb.nlb[0].dns_name : "NLB disabled (account restriction)"
}

output "target_group_arn" {
  description = "ARN of the NLB target group"
  value       = aws_lb_target_group.app.arn
}
