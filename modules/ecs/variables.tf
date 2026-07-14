variable "project_name"      { type = string }
variable "aws_region"        { type = string }
variable "private_subnet_id" { type = string }
variable "ecs_sg_id"         { type = string }
variable "backend_tg_arn"    { type = string }
variable "frontend_tg_arn"   { type = string }
variable "backend_image"     { type = string }
variable "frontend_image"    { type = string }