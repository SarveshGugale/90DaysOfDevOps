# Create a `main.tf` and define these resources one by one:
# 1. `aws_vpc` -- CIDR block `10.0.0.0/16`, tag it `"TerraWeek-VPC"`
# 2. `aws_subnet` -- CIDR block `10.0.1.0/24`, reference the VPC ID from step 1, enable public IP on launch, tag it `"TerraWeek-Public-Subnet"`
# 3. `aws_internet_gateway` -- attach it to the VPC
# 4. `aws_route_table` -- create it in the VPC, add a route for `0.0.0.0/0` pointing to the internet gateway
# 5. `aws_route_table_association` -- associate the route table with the subnet

# Run `terraform plan` -- you should see 5 resources to create.


resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr

    tags = {
        Name = "${var.env}-vpc"
    } 
}

resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.subnet_cidr
    map_public_ip_on_launch = true

    tags = {
      Name = "${var.env}-public-subnet"
    }
}

resource "aws_internet_gateway" "IGW" {
    vpc_id = aws_vpc.main.id
    tags = {
        Name = "${var.env}-IGW"
    } 
}

resource "aws_route_table" "public_rt" {
     vpc_id = aws_vpc.main.id

    route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.IGW.id
   }

  tags = {
    Name = "${var.env}-Public-rt"
  }
}

resource "aws_route_table_association" "public_rt_association" {
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.public_rt.id
}


# Security groups 

resource "aws_security_group" "terra_sg" {
  name        = "TerraWeek-SG"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.env}-SG"
  }
}

# Ec2 Instance

resource "aws_instance" "my_instance" {

    ami           = var.ami_id
    instance_type = var.instance_type

    subnet_id = aws_subnet.public_subnet.id

    vpc_security_group_ids = [
         aws_security_group.terra_sg.id
     ]

    associate_public_ip_address = true

    tags = {
        Name = "${var.env}-Server"
    }
    lifecycle {
        create_before_destroy = true
    } 
}