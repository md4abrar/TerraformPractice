variable "instance_name" {
  type        = string
  description = "Name tag for the instance"
}

variable "ami_id" {
  type        = string
  description = "AMI ID to use for the EC2 instance"
}

variable "instance_type" {
  type        = string
  description = "Type of EC2 instance"
}

variable "volume_size" {
  type        = number
  description = "Size of the root volume in GB"
}

variable "key_name" {
  type        = string
  description = "Name of the key pair"
}