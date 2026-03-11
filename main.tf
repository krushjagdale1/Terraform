# Generate private key
resource "tls_private_key" "terraform_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Create AWS key pair
resource "aws_key_pair" "generated_key" {
  key_name   = "terraform-generated-key"
  public_key = tls_private_key.terraform_key.public_key_openssh
}

# Save private key as .pem file
resource "local_file" "private_key" {
  content  = tls_private_key.terraform_key.private_key_pem
  filename = "terraform-key.pem"
}

# Create EC2 instance
resource "aws_instance" "my_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = aws_key_pair.generated_key.key_name

  tags = {
    Name = var.instance_name
  }
}