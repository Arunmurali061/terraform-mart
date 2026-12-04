variable "environments" {
  description = "Terraform Mart environments"

  type = map(object({
    container_name = string
    external_port  = number
  }))
}
