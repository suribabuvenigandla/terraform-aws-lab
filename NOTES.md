# Terraform AWS Lab — Architecture & SRE Runbook

## 1. Modular Architecture Overview
- **VPC Module (`modules/vpc`)**: Provisions `10.0.0.0/16` across 2 AZs (`us-east-1a`, `us-east-1b`) with public/private subnets, Internet Gateway, NAT Gateway, and route table associations.
- **Security Group Module (`modules/security-group`)**: Uses standalone `aws_vpc_security_group_ingress_rule` and `aws_vpc_security_group_egress_rule` resources rather than inline blocks to eliminate circular dependencies across modules.
- **EC2 Module (`modules/ec2`)**: Queries the latest Amazon Linux 2023 AMI dynamically (`data.aws_ami`), enforces IMDSv2 (`http_tokens = "required"`), and bootstraps a Python HTTP health endpoint on port 80.
- **NLB Module (`modules/nlb`)**: Provisions a TCP/HTTP health-checked Target Group and instance attachment, with a conditional `enable_nlb` toggle (`count = var.enable_nlb ? 1 : 0`) to handle sandbox account ELBv2 creation limits without breaking CI/CD.
- **Remote State (`backend.tf`)**: Stores state in a versioned, AES256-encrypted S3 bucket with native S3 state locking (`use_lockfile = true`).

## 2. Production Lessons & Troubleshooting Wins
1. **State Recovery via `terraform import`**: When an S3 bucket creation failed due to missing IAM permissions after local state removal, all 20 live AWS resources were re-imported into state and verified with `terraform plan` (`No changes`) before migrating to S3.
2. **NLB Client IP Preservation**: Because an AWS NLB preserves client source IPs by default, EC2 security group ingress must permit external client CIDRs (not just the VPC CIDR) for end-to-end traffic.
3. **File Ownership in SSM Sessions**: Running `sudo bash` creates root-owned `.terraform/` and state files; always run Terraform as `ec2-user` to keep Git and CI workflows clean.

## 3. Daily Terraform Operations Cheatsheet
- `terraform fmt -recursive` — Format all `.tf` files to canonical style.
- `terraform validate` — Check syntax and module variable wiring offline.
- `terraform plan` — Refresh remote S3 state and preview exact diffs before applying.
- `terraform state list` / `terraform state show <addr>` — Inspect tracked resources safely.
- `terraform destroy` — Tear down all tracked resources cleanly when finished.
