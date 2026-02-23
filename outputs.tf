output "public_ip" {
  value = aws_instance.jenkins_server.public_ip
}

output "public_dns" {
  value = aws_instance.jenkins_server.public_dns
}

output "ssh_command" {
  value = "ssh -i 'Devops-key.pem' ubuntu@${aws_instance.jenkins_server.public_dns}"
}

output "jenkins_url" {
  value = "http://${aws_instance.jenkins_server.public_dns}:8080"
}