variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "ngo"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr_1" {
  description = "CIDR block for public subnet 1"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr_1" {
  description = "CIDR block for private subnet 1"
  type        = string
  default     = "10.0.3.0/24"
}

variable "private_subnet_cidr_2" {
  description = "CIDR block for private subnet 2"
  type        = string
  default     = "10.0.4.0/24"
}

variable "availability_zone1" {
  type = string
}

variable "availability_zone2" {
  type = string
}

variable "availability_zone3" {
  type = string
}

variable "destination_cidr_block" {
  type    = string
  default = "0.0.0.0/0"
}

variable "instance_type" {
  type = string
}
variable "db_username" {
  description = "Database username"
  type        = string
  sensitive   = true
}

variable "db_name" {
  type = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  default     = "pass123!"
  sensitive   = true
}

variable "ssh_allowed_ips" {
  description = "IP ranges allowed for SSH access"
  type        = list(string)
  default     = ["182.76.141.104/29", "115.112.142.32/29", "14.97.73.248/29"]
}

variable "instance_class" {
  type = string
}