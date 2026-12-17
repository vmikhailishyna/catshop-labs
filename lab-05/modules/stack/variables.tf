variable "env" {
  type        = string
  description = "integration or prod. Decides every name in this stack."
}

variable "image" {
  type        = string
  description = "The image, pinned by digest: ghcr.io/owner/repo@sha256:..."

  validation {
    condition     = can(regex("@sha256:", var.image))
    error_message = "Pin the image by digest. A tag can move, and then prod is not what integration ran."
  }
}

variable "edge_network" {
  type        = string
  description = "The shared network, created by ../../edge."
}

variable "replicas" {
  type    = number
  default = 2

  validation {
    condition     = var.replicas >= 2
    error_message = "One copy is not redundancy."
  }
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "app_secret" {
  type      = string
  sensitive = true
}

variable "cat_greeting" {
  type = string
}

variable "git_sha" {
  type    = string
  default = "unknown"
}