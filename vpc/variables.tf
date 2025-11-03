variable "env_name" {
  type = string
  default = "develop"
}

variable "subnet-cidr" {
  type = string
}

variable "subnet-zone" {
  type = string
}

variable "subnet-count" {
  type = number
  default = 1
}
