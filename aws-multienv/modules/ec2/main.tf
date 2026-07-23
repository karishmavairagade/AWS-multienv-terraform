#key pair

resource "aws_key_pair" "my_ec2_pair" {
  key_name   = "${var.env}-terra-automate-key"
  public_key = file("/home/karishma/Downloads/terra-autoserver-key.pub")
}
# EC2 instance
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}


#VPC

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

#security Group

resource "aws_security_group" "my_ec2_sg"{
  name = "${var.env}-terra-auto-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id = aws_default_vpc.default.id

  tags = {
    Name = "allow tls"
  }
}

# Ingress

resource "aws_security_group_rule" "allow_ssh" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"] #  Opens SSH to the public internet
  security_group_id = aws_security_group.my_ec2_sg.id
}

resource "aws_security_group_rule" "allow_http" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"] #  
  security_group_id = aws_security_group.my_ec2_sg.id
}

# Egress
resource "aws_vpc_security_group_egress_rule" "allow_all_outbound" {
  security_group_id = aws_security_group.my_ec2_sg.id
  cidr_ipv4       = "0.0.0.0/0"
  ip_protocol       = "-1" # Represents all protocols
}

resource "aws_ec2_instance_state" "my_ec2_instance_state" {
  count = var.ec2_instance_count 
  instance_id = aws_instance.my_ec2_instance[count.index].id
  state       = var.ec2_instance_state
}

# AWS instance
resource "aws_instance" "my_ec2_instance" {
   count = var.ec2_instance_count 
   ami = var.ec2_ami_id 
  instance_type = var.ec2_instance_type
  vpc_security_group_ids = [aws_security_group.my_ec2_sg.id]
  key_name = aws_key_pair.my_ec2_pair.key_name
  
  

  tags = {
    Name = "${var.env}-terra-server-${count.index}" 
     Environment = var.env

}
  
  
 root_block_device {
  volume_size = var.ec2_volume_size
  volume_type = "gp3"
 }
  }







