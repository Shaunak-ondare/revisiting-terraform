variable "aws_region" {
  description = "to specify in which region we are provisioning the resources"
  type        = string
}
variable "instance_type" {
  description = "to specify the type of instance"
  type        = string
}

variable "instance_name" {
  description = "to specify the name of the instance"
  type        = string
}
variable "db_password" {
  description = "db password"
  type = string
}