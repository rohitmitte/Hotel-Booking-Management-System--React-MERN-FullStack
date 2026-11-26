output "instance_id" {
  value = aws_instance.hotel_devops.id
}

output "public_ip" {
  value = aws_instance.hotel_devops.public_ip
}
