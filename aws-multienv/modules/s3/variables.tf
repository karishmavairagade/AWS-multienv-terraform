variable "s3_bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
  default     = "karishma-multienv-s3-bucket"
}

variable "env" {
    description = "Environment name"
    type        = string
}

variable "s3_bucket_count" {
    description = "Number of S3 buckets"
    type        = number
}