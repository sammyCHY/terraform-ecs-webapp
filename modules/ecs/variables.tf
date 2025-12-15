variable "cluster_name" {
  type = string
}

variable "app_name" {
  type = string
}

variable "ecr_repository_url" {
  type = string
}

variable "cpu" {
  type    = string
  default = "256"
}

variable "memory" {
  type    = string
  default = "512"
}

variable "execution_role_arn" {
  type = string
}

variable "task_role_arn" {
  type = string
}

variable "container_port" {
  type    = number
  default = 80
}

variable "subnets" {
  type = list(string)
}

variable "security_group_id" {
  type = string
}
