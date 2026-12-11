variable "name" {
  type        = string
  description = "Repository name, e.g. banking/account-service"
}

variable "max_image_count" {
  type    = number
  default = 20
}