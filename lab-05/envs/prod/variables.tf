variable "docker_host" { type = string }

variable "image" {
  type        = string
  description = "Handed in by the pipeline, by digest. The same digest reaches both roots."
}

variable "edge_network" {
  type    = string
  default = "catshop-edge"
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "app_secret" {
  type      = string
  sensitive = true
}

variable "cat_greeting" { type = string }

variable "git_sha" {
  type    = string
  default = "unknown"
}