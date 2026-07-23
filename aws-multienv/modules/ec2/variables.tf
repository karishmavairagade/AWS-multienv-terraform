variable "ec2_instance_name" {
  description = "Name of the EC2 instance"
  type        = string
  default     = "Terra-automate-server"
}
variable "ec2_volume_size" {
  description = "Size of the EC2 instance root volume in GB"
  type        = number
  default     = 10
}   
variable "ec2_instance_state" {
  description = "State of the EC2 instance (running or stopped)"
  type        = string
  default     = "running"
}

variable "ec2_instance_type" {
  description = "Type of the EC2 instance"
  type        = string
  default     = "t3.micro"
}

variable "ec2_ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0b826bb6d96d2afe4"
  }

variable "ec2_instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
}

variable "env" {
    description = "Environment name"
    type        = string
}

