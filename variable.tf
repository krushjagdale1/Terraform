variable "region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.medium"
}

variable "ami_id" {
  description = "AMI ID"
  default     = "ami-031283482dcfced88"
}

variable "instance_name" {
  description = "EC2 instance name"
  default     = "terraform-ec2"
}