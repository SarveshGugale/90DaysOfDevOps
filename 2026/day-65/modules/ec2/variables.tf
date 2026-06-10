
variable "ami_id" {
  description = "AMI ID for EC2"
  type        = string  
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where instance will be launched"
  type        = string
}

variable "sg_id" {
  description = "Security Group ID"
  type        = string
}