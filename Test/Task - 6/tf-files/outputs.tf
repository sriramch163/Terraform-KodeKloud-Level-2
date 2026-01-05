output "kke_iam_user_name" {
  description = "Name of the IAM user"
  value       = aws_iam_user.lb_user.name
}