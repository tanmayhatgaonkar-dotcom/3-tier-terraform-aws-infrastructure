
output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "nat_gateway_id" {
  value = module.vpc.nat_gateway_id
}


output "web_instance_id" {
  value = module.ec2.web_instance_id
}

output "web_public_ip" {
  value = module.ec2.web_public_ip
}

output "web_public_dns" {
  value = module.ec2.web_public_dns
}

output "app_instance_id" {
  value = module.ec2.app_instance_id
}

output "app_private_ip" {
  value = module.ec2.app_private_ip
}
