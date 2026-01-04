resource "aws_sns_topic" "xfusion_sns" {
  name = "xfusion-sns-topic"
}

resource "aws_cloudwatch_metric_alarm" "xfusion_cpu_alarm" {
  alarm_name          = "xfusion-cpu-alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "60"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "Alarm when server CPU exceeds 80%"
  actions_enabled     = true

  alarm_actions       = [aws_sns_topic.xfusion_sns.arn]
}