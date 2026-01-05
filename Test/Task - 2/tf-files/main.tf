resource "aws_sns_topic" "sns_topic" {
  name = "devops-sns-topic-t1q3"
}



resource "aws_instance" "ec2_instance" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  tags = {
    Name = "devops-ec2-t1q3"
  }
}


resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {
  alarm_name          = "devops-alarm-t1q3"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300  # 5 minutes
  statistic           = "Average"
  threshold           = 90

  dimensions = {
    InstanceId = aws_instance.ec2_instance.id
  }

  alarm_description = "Alarm when CPU exceeds 90%"
  
  # Reference the SNS topic resource directly
  alarm_actions     = [aws_sns_topic.sns_topic.arn]
}