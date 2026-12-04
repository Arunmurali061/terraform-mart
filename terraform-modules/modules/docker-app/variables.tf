variable "container_name" {
  type = string
}

variable "image_id" {
  type = string
}

variable "external_port" {
  type = number
}

variable "internal_port" {
  type    = number
  default = 80
}
