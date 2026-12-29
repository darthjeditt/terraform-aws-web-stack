variable "name" {
  description = "Prefix for every resource name."
  type        = string
  default     = "web-stack"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,18}[a-z0-9]$", var.name))
    error_message = "Use 3 to 20 lowercase letters, digits and hyphens, starting with a letter."
  }
}

variable "region" {
  description = "AWS region. The default is Sydney."
  type        = string
  default     = "ap-southeast-2"
}

variable "vpc_cidr" {
  description = "Address range for the network."
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "Size of each web server."
  type        = string
  default     = "t3.micro"
}

variable "web_servers" {
  description = "Fewest and most web servers to run."
  type        = object({ min = number, max = number })
  default     = { min = 2, max = 4 }
  validation {
    condition     = var.web_servers.min >= 1 && var.web_servers.max >= var.web_servers.min
    error_message = "min must be at least 1, and max can't be below min."
  }
}
