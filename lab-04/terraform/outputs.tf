output "url" {
  description = "Where the stack answers from outside."
  value       = var.public_url != "" ? var.public_url : "http://${var.bind_ip}:${var.port}"
}

output "backends" {
  description = "The names in the proxy's pool."
  value       = docker_container.web[*].name
}