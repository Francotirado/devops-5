terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = "~>1.12.0"
}

resource "yandex_vpc_network" "vpc_dev"{
  name = var.env_name
}

resource "yandex_vpc_subnet" "vpc_subnet"{
  name = "${var.env_name}-sub"
  zone = var.subnet-zone
  network_id = yandex_vpc_network.vpc_dev.id
  v4_cidr_blocks = [var.subnet-cidr]
}
