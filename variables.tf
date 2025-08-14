variable "aws_region" {
  description = "AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "iam_user_name" {
  description = "Name of the IAM user"
  type        = string
  default     = "Chuks"
}

variable "password_length" {
  description = "Length of the generated console password"
  type        = number
  default     = 16
}

variable "policy_arn" {
  description = "IAM policy ARN to attach to the user"
  type        = string
  default     = "arn:aws:iam::aws:policy/AdministratorAccess"
}

variable "force_destroy" {
  description = "Allow the user to be destroyed even if it has non-Terraform-managed access keys, login profiles, etc."
  type        = bool
  default     = false
}