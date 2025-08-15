terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-state-dev-md" # Must exist
    key            = "ec2/t2micro.tfstate"
    region         = "us-east-1"
    encrypt        = true
  }
}

provider "aws" {
  region = "us-east-1"
}

# Generate private key
resource "tls_private_key" "md" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Create AWS Key Pair
resource "aws_key_pair" "md" {
  key_name   = "md"
  public_key = tls_private_key.md.public_key_openssh
}

# Save private key locally
resource "local_file" "md_private_key" {
  filename        = "${path.module}/md.pem"
  content         = tls_private_key.md.private_key_pem
  file_permission = "0400"
}

# Call the EC2 module
module "ec2" {
  source        = "./modules/ec2"
  instance_name = "t2micro-example"
  ami_id        = "ami-0de716d6197524dd9" # Amazon Linux 2 for us-east-1
  instance_type = "t2.micro"
  volume_size   = 10
  key_name      = aws_key_pair.md.key_name
}

output "ec2_instance_id" {
  value = module.ec2.instance_id
}

output "ec2_public_ip" {
  value = module.ec2.public_ip
}
