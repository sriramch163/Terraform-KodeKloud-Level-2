output "kke_iam_role_name" {
  description = "Name of the role created"
  value       = aws_iam_role.my_role.name
}

output "kke_iam_policy_name" {
  description = "Name of the policy created"
  value       = aws_iam_policy.my_policy.name
}