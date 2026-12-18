# The front door, and its own state: destroying an environment cannot take it.

terraform {
  required_version = ">= 1.6"
  required_providers {
    docker = { source = "kreuzwerker/docker", version = "3.9.0" }
  }
}

provider "docker" {
  host = var.docker_host
}

# Each environment's proxy joins this network; the edge reaches them by name.
resource "docker_network" "edge" {
  name = "catshop-edge"
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

# The only published port in the whole space.
resource "docker_container" "edge" {
  name    = "edge"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"

  networks_advanced { name = docker_network.edge.name }

  ports {
    internal = 80
    external = var.port
    ip       = var.bind_ip
  }

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", { envs = var.envs })
  }
}