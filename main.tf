#resource "yandex_vpc_network" "develop" {
#  name = var.vpc_name
#}

#resource "yandex_vpc_subnet" "develop-a" {
#  name           = var.vpc_name
#  zone           = var.default_zone.0
#  network_id     = yandex_vpc_network.develop.id
#  v4_cidr_blocks = var.default_cidr-1
#}

module "vpc" {
  source = "./vpc"
  env_name = "develop"
  subnet-zone = "ru-central1-a"
  subnet-cidr = "10.0.1.0/24"
}

resource "yandex_vpc_subnet" "develop-b" {
  name           = var.vpc_name-b
  zone           = var.default_zone.1
  network_id     = module.vpc.vpc_dev
  v4_cidr_blocks = var.default_cidr-2
}

module "analytics-vm" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main"
  env_name       = var.env_name.0
  network_id     = module.vpc.vpc_dev
  subnet_zones   = [var.default_zone.0,var.default_zone.1]
  subnet_ids     = [module.vpc.vpc_subnet,yandex_vpc_subnet.develop-b.id]
  instance_name  = var.instance_name.0
  instance_count = 2
  image_family   = var.image_name
  public_ip      = true

  labels = { 
    project = "analytics"
  }

  metadata = {
    user-data          = data.template_file.cloudinit.rendered #Для демонстрации №3
    serial-port-enable = 1
  }

}

module "marketing-vm" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=main"
  env_name       = var.env_name.1
  network_id     = module.vpc.vpc_dev
  subnet_zones   = [var.default_zone.0]
  subnet_ids     = [module.vpc.vpc_subnet]
  instance_name  = var.instance_name.1
  instance_count = 1	
  image_family   = var.image_name
  public_ip      = true

  labels = {
    project = "marketing"
  }

  metadata = {
    user-data          = data.template_file.cloudinit.rendered #Для демонстрации №3
    serial-port-enable = 1
  }

}

#Пример передачи cloud-config в ВМ для демонстрации №3
data "template_file" "cloudinit" {
  template = file("./cloud-init.yml")

  vars = {
    username = var.username
    ssh_public_key = file(var.vms_ssh_root_key)
    packages = jsonencode(var.packages)
  }
}
