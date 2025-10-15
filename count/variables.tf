variable "instances" {
   default = [ "mongodb", "redis", "mysql", "rabbitmq", "catalogue", "user", "cart", "shipping", "payment", "frontend" ]
}

variable "zone_id" {
    default = "Z00155401S0S0TANIYY1H"
}

variable "domain_name" {
     default = "daws86pavan.cyou"
  }