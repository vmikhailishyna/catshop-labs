variable "docker_host" {
  type        = string
  description = "Where the Docker daemon listens. The workflow sets TF_VAR_docker_host."
}

variable "port" {
  type        = number
  description = "The host port the proxy publishes on. Given by the workflow."
  default     = 8080
}

variable "bind_ip" {
  type        = string
  description = "The host address the proxy binds to. Given by the workflow."
  default     = "127.0.0.1"
}

variable "name" {
  type        = string
  description = "Prefix for every resource this stack creates."
  default     = "catshop"
}

variable "replicas" {
  type        = number
  description = "How many web copies sit behind the proxy."
  default     = 2

  validation {
    condition     = var.replicas >= 2
    error_message = "One copy is not redundancy."
  }
}

variable "public_url" {
  type        = string
  description = "Where the stack answers from outside. The workflow sets TF_VAR_public_url."
  default     = ""
}