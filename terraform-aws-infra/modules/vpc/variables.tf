variable "name" { type = string }
variable "cidr" { type = string }
variable "public_cidr_c" { type = string }
variable "public_cidr_d" { type = string }
variable "private_cidr_a" { type = string }
variable "private_cidr_b" { type = string }

variable "azs" {
  default  = ["us-east-1a", "us-east-1b", "us-east-1c"]
  type     = list(string)
}
variable "tags" { type = map(string) }
