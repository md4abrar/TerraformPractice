Developers
operations



Devops Engineer
Infrastructure - AWS, Kubernetes, Terraform, CF,  : Platform Engineer

Build Engineer - Jenkins Builds monitor | Devops Engineer
CI/CD
Dev -> Code -> Github -> Jenkins -> BUILD (java [ pizza hut [ basic pizzas, add toppings]], pom.xml | abc.jar, mvn clean build)
-> Store(Jfrog) -> Secure (SonarQube) -> Deployment [ Dev, Stage, Prod], [ Dev, QA, Stage, Prod]

Env specific configurations
1. DB - dominos123dev, dominos123qa
2. S3 - 
3. ACCESS KEY

config.xml

Docker & Kubernetes | 

Terraform | 


Jenkins

Git cmds and Github Actions
'''
echo "# TerraformPractice" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M master
git remote add origin https://github.com/md4abrar/TerraformPractice.git
git push -u origin master
'''
or

git remote add origin https://github.com/md4abrar/TerraformPractice.git
git branch -M master
git push -u origin master


Python : api cpu usage count for mulesoft. [ https://github.com/md4abrar/python_scripts/blob/master/MuleSoft/GetCpuUsage_MulesoftCloudhubApis.py]







Terraform - Infra provisioner
HCL lang
providers - .terraform/provider/registry.terraform.io/aws/5.0/darm_64/.exe

main.tf - terraform config file

terraform init - .terraform , terraform.state
terraform plan - compares config with actual state in aws
 -> +/-/~
terraform apply --auto-approve 

state management ( remote backend) - saved in s3 terraform.state, { consistency in environment and avoids conflicts in infra}

locking - 

'''
terraform {
  backend "s3" {
    bucket         = "terraform-state-dev"   # Your S3 bucket name
    key            = "dev.tfstate" # Path inside bucket
    region         = "us-east-1"              # Region of your S3 bucket
    encrypt        = true                     # Enable server-side encryption
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}


    provider "aws" {
    region = "us-east-1" # Change to your desired region
    }

    resource "aws_instance" "r4_large_instance" {
    ami           = "ami-0c02fb55956c7d316" # Replace with your desired AMI ID
    instance_type = "r4.large"
    key_name      = "my-key" # Replace with your existing key pair name

    root_block_device {
        volume_size = 100  # Size in GB
        volume_type = "gp3"
    }

    tags = {
        Name = "r4-large-instance"
    }
    }


    resource "aws_instance" "r4_large_instance" {
    ami           = "ami-0c02fb55956c7d316" # Replace with your desired AMI ID
    instance_type = "r4.large"
    key_name      = "my-key" # Replace with your existing key pair name

    root_block_device {
        volume_size = 100  # Size in GB
        volume_type = "gp3"
    }

    tags = {
        Name = "r4-large-instance"
    }
    }


'''


State management - 

Locking - Dynam db table should be created and the name should match terraform config

modules - 

use cases - 
our customers ops, needed to spin up environment each time a new customer is onboarded for there product. They were doing it manually so i had written a simple terraform module to create all the initial infrastucture needed for the product which included 3 servers with the specified custom built ami ids containing the application config , (web{public},private -> app,adapter) along with sgs.

apart from that
