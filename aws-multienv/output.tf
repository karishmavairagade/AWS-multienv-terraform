output "current_workspace" {
  description = "The active Terraform workspace"
  value       = terraform.workspace
}

output "ec2_public_ips" {
  description = "Public IPs of the EC2 instances"
  value       = module.ec2.ec2_public_ip
}

output "s3_bucket_names" {
  description = "Names of the S3 buckets"
  value       = module.s3.bucket_names
}


output "dynamodb_table_names" {
  description = "Names of the DynamoDB tables"
  value       = module.dynamodb.table_names
}

output "all_ec2_instance_ids" {
  description = "IDs of the instances created by the EC2 module"
  value       = module.ec2.instance_ids
}

