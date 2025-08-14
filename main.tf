terraform {
  cloud {
    organization = "ChuksTech"
    workspaces {
      name = "Iam-user"
    }
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Provider
provider "aws" {
  region = var.aws_region
}

# IAM User
resource "aws_iam_user" "example" {
  name          = var.iam_user_name
  path          = "/"
  force_destroy = var.force_destroy

  tags = {
    Name        = var.iam_user_name
    Environment = "development"
    ManagedBy   = "terraform"
  }
}

# Console login profile
resource "aws_iam_user_login_profile" "console_login" {
  user                    = aws_iam_user.example.name
  password_reset_required = true
  password_length         = var.password_length
}

# Attach Policy
resource "aws_iam_user_policy_attachment" "admin_attach" {
  user       = aws_iam_user.example.name
  policy_arn = var.policy_arn
}