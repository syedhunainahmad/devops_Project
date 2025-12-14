variable "cluster_name" {
  type    = string
  default = "devops-eks"
}

variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}
