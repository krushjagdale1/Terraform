output "instance_id" {
  value = aws_instance.my_ec2.id
}

output "public_ip" {
  value = aws_instance.my_ec2.public_ip
}

output "keypair_name" {
  value = aws_key_pair.generated_key.key_name
}