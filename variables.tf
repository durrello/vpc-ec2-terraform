variable "instance_name" {
  type        = string
  description = "The name of the EC2 instance"
}

variable "instance_type" {
  type        = string
  description = "The type of the EC2 instance"
}

variable "ami_id" {
  type        = string
  description = "The AMI ID for the EC2 instance"
}

variable "vpc_name" {
  type        = string
  description = "The name of the VPC"
}

variable "vpc_cidr" {
  type        = string
  description = "The CIDR block for the VPC"
}

variable "availability_zones" {
  type        = list(string)
  description = "The availability zones for the VPC"
}

variable "private_subnets" {
  type        = list(string)
  description = "The CIDR blocks for the private subnets"
}

variable "public_subnets" {
  type        = list(string)
  description = "The CIDR blocks for the public subnets"
}

