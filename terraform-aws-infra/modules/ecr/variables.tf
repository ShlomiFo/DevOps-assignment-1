variable "name" {
  type        = string
  description = "The name of the ECR repository"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the ECR repository"
  default     = {}  # Optional: avoids errors if no tags are passed
}
