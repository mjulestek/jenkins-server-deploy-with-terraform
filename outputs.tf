# The Jenkins server's fixed public IP — used throughout this guide,
# and needed again in Project 2 as jenkins_ip_cidr.
output "jenkins_public_ip" {
  value = aws_instance.jenkins_server.public_ip
}

# The full URL to open in a browser to reach the Jenkins dashboard.
output "jenkins_url" {
  value = "http://${aws_instance.jenkins_server.public_ip}:8080"
}

# A ready-to-paste SSH command for administering the server directly.
output "jenkins_ssh_command" {
  value = "ssh -i ~/.ssh/application-server-key.pem ubuntu@${aws_instance.jenkins_server.public_ip}"
}