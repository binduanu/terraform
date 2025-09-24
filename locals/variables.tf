# variable "ami_id" {
#   default = "ami-0b4f379183e5706b9"
# }

variable "instance_names" {
  type = list
  default = ["MongoDB", "Cart", "Catalogue", "User" , "Redis", "MySQL", "RabbitMQ", "Shipping", "Payment", "Web"]
}

variable "zone_id" {
  default = "Z04984292RKFUOQVGL4SK"
}

variable "domain" {
  default = "bindiyavijay.site"
}

variable "isPROD" {
  default = false
}