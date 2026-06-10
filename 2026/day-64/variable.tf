variable "region" {
    default = "us-east-2"
    type = string
    description = "This default region" 
}

variable "vpc_cidr" {
    default = "10.0.0.0/16"
    type = string 
}

variable "subnet_cidr"{
    default = "10.0.1.0/24"
    type = string
}
variable "instance_type" {
    default = "t3.micro"
    type = string 
}

variable "ami_id" {
    default = "ami-0fe18bc3cfa53a248"
    type = string 
    description = "This is ami"
  
}


variable "project_name"{
   default = "my-project"
   type = string
}

variable "env" {
   default = "dev"
   type = string
}

variable "allowed_ports" {
   type        = list(number)
   default     = [22, 80, 443]
   description = "Allowed ingress ports"
}

variable "extra_tags" {
   type        = map(string)
   default     = {}
   description = "Additional tags"
}