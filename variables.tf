variable "ec2_instance_type" {
  description = "Type of EC2 instance to create"
  default     = "t2.micro"
  type        = string
}

variable "ec2_root_storage_size" {
  description = "Size of the root storage volume in GB"
  default     = 9
  type        = number
}

variable "ec2_ami_id" {
  description = "AMI ID for the EC2 instance"
  default     = "ami-091138d0f0d41ff90" # Ubuntu
  type        = string
}


variable "env" {

  default = "dev"
  type    = string
}