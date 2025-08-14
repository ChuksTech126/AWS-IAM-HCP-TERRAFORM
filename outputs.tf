output "iam_user_name" {
  description = "The IAM username"
  value       = aws_iam_user.example.name
}

output "console_login_url" {
  description = "AWS Console login URL"
  value       = "https://console.aws.amazon.com/"
}

output "iam_user_console_password" {
  description = "Temporary AWS console password"
  value       = aws_iam_user_login_profile.console_login.password
  sensitive   = true
}