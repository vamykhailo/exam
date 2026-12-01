terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/dockerDesktopLinuxEngine"
}

variable "image_tag" {
  type        = string
  description = "Full Git commit SHA used as the Docker image tag"
}

resource "docker_image" "app" {
  name = "vamykhailo/exam:${var.image_tag}"
}

resource "docker_container" "exam" {
  name       = "exam"
  image      = docker_image.app.image_id
  stdin_open = true
  tty        = true
  start      = false
  must_run   = false
}