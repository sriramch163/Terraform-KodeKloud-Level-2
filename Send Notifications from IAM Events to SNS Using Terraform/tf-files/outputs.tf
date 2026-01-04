output "kke_sns_topic_name" {
  description = "The name of the SNS topic"
  value       = aws_sns_topic.topic.name
}

output "kke_role_name" {
  description = "The name of the IAM role"
  value       = aws_iam_role.role.name
}

output "kke_policy_name" {
  description = "The name of the IAM policy"
  value       = aws_iam_policy.policy.name
}