output "ssh_sg_id" {
  description = "Security Group ID for SSH"
  value       = aws_security_group.ssh.id
}

output "http_sg_id" {
  description = "Security Group ID for HTTP"
  value       = aws_security_group.http.id
}
