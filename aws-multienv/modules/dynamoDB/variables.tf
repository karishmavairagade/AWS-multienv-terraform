variable "env" {
  description = "Environment name (from terraform.workspace)"
  type        = string
}

variable "dynamodb_table_count" {
  description = "Number of DynamoDB tables to create"
  type        = number
}

variable "table_name" {
  description = "Name of the DynamoDB table"
  type        = string
}



