output "Web-app-public-ip" {
  value = aws_instance.web.public_ip
}
output "db-machine-private-ip" {
  value = aws_instance.db.private_ip
}