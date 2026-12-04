
variable "image_name" {
  description = "Docker image name"
  type        = string
  default     = "terraform-mart:v1"
}

variable "container_name" {
  description = "Docker container name"
  type        = string
  default     = "terraform-mart-container"
}

variable "internal_port" {
  description = "Nginx container port"
  type        = number
  default     = 80
}

variable "external_port" {
  description = "Host machine port"
  type        = number
  default     = 8085
}
