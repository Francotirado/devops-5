###cloud vars
#variable "token" {
#  type        = string
#  description = "OAuth-token; https://cloud.yandex.ru/docs/iam/concepts/authorization/oauth-token"
#}

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = list(string)
  default     = ["ru-central1-a","ru-central1-b"]
}

variable "default_cidr-1" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "default_cidr-2" {
  type        = list(string)
  default     = ["10.0.2.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

variable "vpc_name-b" {
  type        = string
  default     = "develop-1"
  description = "VPC network&subnet name"
}


###common vars

variable "vms_ssh_root_key" {
  type        = string
  default     = "~/.ssh/yc-vm-1.pub"
}

###example vm_web var
variable "vm_web_name" {
  type        = string
  default     = "netology-develop-platform-web"
  description = "example vm_web_ prefix"
}

###example vm_db var
variable "vm_db_name" {
  type        = string
  default     = "netology-develop-platform-db"
  description = "example vm_db_ prefix"
}

variable "username" {
  type = string
  default = "ubuntu"
}

variable "packages" {
  type = list(string)
  default = ["vim", "nginx"]
}

variable "image_name" {
  type = string
  default = "ubuntu-2004-lts"
}

variable "instance_name" {
  type = list(string)
  default = ["analytics-vm","marketing-vm"]
}

variable "env_name" { 
  type = list(string)
  default = ["dev","stage"]
}
