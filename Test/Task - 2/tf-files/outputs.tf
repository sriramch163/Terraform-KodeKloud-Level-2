output "KKE_instance_name" {
  description = "The EC2 instance name tag"
  value       = aws_instance.ec2_instance.tags.Name
}

output "KKE_alarm_name" {
  description = "The CloudWatch alarm name"
  value       = aws_cloudwatch_metric_alarm.cpu_alarm.alarm_name
}