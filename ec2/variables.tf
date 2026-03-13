#Top level variables
variable "aws_region" {
  description = "Set this variable if you use another aws region."
  type        = string
  default     = "ap-southeast-2"
}

variable "createdby" {
  description = "resource created by"
  default     = "terraform"
}

variable "server_name" {
  description = "Host Server Name"
  #default     = "(ms-sql-server)"
}

variable "ssh_key_name" {
  description = "File name to save your private key"
  type        = string
  default     = "ec2-terraform"
}

variable "private_key_name" {
  description = "File name to save your private key"
  type        = string
  default     = "ec2-terraform.pem"
}

variable "path" {
  description = "Full path to you ssh folder or other folder to save private key"
  type        = string
  default     = "./ssh"
}


variable "common_tags" {
  description = "A map of tags that will be applied to all resources."
  type        = map(string)
  default = {
    Environment = "Dev"
    Owner       = "Victor"
    costgroup   = "SRE"
  }
}