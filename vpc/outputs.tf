output "vpc_dev" {
  value = yandex_vpc_network.vpc_dev.id
}

output "vpc_subnet" {
  value = yandex_vpc_subnet.vpc_subnet.id
}
