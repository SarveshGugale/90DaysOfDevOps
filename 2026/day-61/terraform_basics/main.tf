terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
    region = "us-east-2"
}

resource "aws_s3_bucket" "my_bucket" {
    bucket = "sarvesh-demo-2026"

    tags = {
        name = "Terraform-bucket"
       
   }  
}

resource "aws_instance" "my_instance" {
    
    ami = "ami-0fe18bc3cfa53a248"
    instance_type = "t3.micro"
    tags = {
      Name =  "TerraWeek-Modified"
    }
  
}

