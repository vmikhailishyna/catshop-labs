# What an environment IS. Written once, called by envs/integration and envs/prod.

terraform {
  required_providers {
    docker = { source = "kreuzwerker/docker" }
  }
}

# This environment's own network: its database is not resolvable from the other one.
resource "docker_network" "env" {
  name = "${var.env}-net"
}

resource "docker_volume" "pgdata" {
  name = "${var.env}-pgdata"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

# Pinned by digest by the caller, never a tag.
resource "docker_image" "app" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "db" {
  name    = "${var.env}-db"
  image   = docker_image.postgres.image_id
  restart = "unless-stopped"

  networks_advanced { name = docker_network.env.name }

  env = [
    "POSTGRES_DB=catshop",
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD=${var.db_password}",
  ]

  volumes {
    volume_name    = docker_volume.pgdata.name
    container_path = "/var/lib/postgresql/data"
  }
}

# ONE resource, two copies. Only on this environment's network.
resource "docker_container" "app" {
  count = var.replicas

  name     = "${var.env}-app-${count.index}"
  hostname = "${var.env}-app-${count.index}"
  image    = docker_image.app.image_id
  restart  = "unless-stopped"

  networks_advanced { name = docker_network.env.name }

  env = [
    "APP_ENV=${var.env}",
    "CAT_GREETING=${var.cat_greeting}",
    "APP_SECRET=${var.app_secret}",
    "DATABASE_URL=postgresql://catshop:${var.db_password}@${docker_container.db.name}:5432/catshop",
    "IMAGE_DIGEST=${var.image}",
    "GIT_SHA=${var.git_sha}",
  ]
}

# The environment's proxy: on its own network AND on the edge network, so the
# front door can reach it by name. No ports block.
resource "docker_container" "proxy" {
  name    = "${var.env}-proxy"
  image   = docker_image.nginx.image_id
  restart = "unless-stopped"

  networks_advanced { name = docker_network.env.name }
  networks_advanced { name = var.edge_network }

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      backends = docker_container.app[*].name
    })
  }
  lifecycle {
    replace_triggered_by = [docker_container.app]
  }
}