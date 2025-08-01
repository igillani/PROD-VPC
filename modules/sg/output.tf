variable "project" {
  description = "Project name for tagging"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID to attach security groups"
  type        = string
}

variable "ssh_cidr_blocks" {
  description = "List of CIDR blocks allowed for SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "http_cidr_blocks" {
  description = "List of CIDR blocks allowed for HTTP"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
