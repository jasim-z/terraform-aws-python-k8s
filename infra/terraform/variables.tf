variable "aws_region" {
  type    = string
  default = "eu-central-1"
}

variable "cluster_name" {
  type    = string
  default = "flask-eks-cluster"
}

variable "vpc_id" {
  type    = string
  description = "Your default VPC ID in AWS"
}

variable "subnet_ids" {
  type    = list(string)
  description = "List of private subnet IDs in your default VPC"
}
