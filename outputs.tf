output "instance_id" {
  description = "EC2 Instance ID"
  value       = aws_instance.web_server.id
}

output "public_ip" {
  description = "Public IP address"
  value       = aws_instance.web_server.public_ip
}

output "instance_url" {
  description = "URL to access the server"
  value       = "http://${aws_instance.web_server.public_ip}"
}