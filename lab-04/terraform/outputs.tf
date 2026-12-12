output "url" {
  description = "Where the stack answers from outside."
  value       = var.public_url
}

output "backends" {
  description = "The names in the proxy's pool."
  value       = docker_container.web[*].name
}