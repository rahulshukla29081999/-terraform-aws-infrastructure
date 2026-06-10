# key- pair (login)

resource "aws_key_pair" "my_key_pair" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}
# VPC $ Security Grpup

resource "aws_default_vpc" "default" {
}

resource "aws_security_group" "my_security_group" {
  name        = "automate-sg"
  description = "It will add a TF generated security grp"
  vpc_id      = aws_default_vpc.default.id #Interpolation  

  #Inbound rule
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH access from anywhere"

  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP access from anywhere"

  }

  #Outbound rule
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # -1 means all protocols
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound traffic"
  }

  tags = {
    Name = "automate-sg"
  }
}
# EC2 Instance
resource "aws_instance" "my_instance" {
  for_each = tomap({
    "DevOpsJourneyWithRahul-EC2-1" = "t2.micro",
    "DevOpsJourneyWithRahul-EC2-2" = "t2.medium",
  }) # Meta Argument
  #   count           = 3                                           # Meta Argument

  depends_on      = [aws_security_group.my_security_group, aws_key_pair.my_key_pair] #Meta Argument
  key_name        = aws_key_pair.my_key_pair.key_name                                #Interpolation
  security_groups = [aws_security_group.my_security_group.name]                      #Interpolation
  #   instance_type   = var.ec2_instance_type
  instance_type = each.value
  ami           = var.ec2_ami_id           #Ubuntu
  user_data     = file("install_ngnix.sh") #Interpolation

  root_block_device {
    volume_size = var.ec2_root_storage_size
    volume_type = "gp3"
  }
  tags = {
    Name        = each.key
    Environment = var.env

  }
} 