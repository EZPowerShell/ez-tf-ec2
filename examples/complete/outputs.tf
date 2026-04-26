output "instance_id" {
  description = "EC2 instance ID"
  value       = module.ec2.instance_id
}

output "public_ip" {
  description = "Public IP address"
  value       = module.ec2.public_ip
}

output "private_ip" {
  description = "Private IP address"
  value       = module.ec2.private_ip
}

output "private_key_pem" {
  description = "Auto-generated SSH private key (only set when key_name was not provided)"
  value       = module.ec2.private_key_pem
  sensitive   = true
}
