# Create and Configure Alarm Using CloudWatch Using Terraform

## 📌 Task Objective

The objective of this task is to provision an EC2 instance and implement CPU utilization monitoring using Amazon CloudWatch with automated notifications. This involves deploying an EC2 instance for application hosting, configuring a CloudWatch alarm to monitor CPU utilization, and integrating the alarm with an existing SNS topic to send alerts when CPU usage exceeds defined thresholds. All resources must be managed using Terraform following Infrastructure as Code best practices, with key resource details exposed via outputs.

## 📁 Directory Structure

```
Create and Configure Alarm Using CloudWatch Using Terraform/
├── Task/
│   └── task.png                 # Task requirements screenshot
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration
│   └── outputs.tf               # Output definitions
├── cmds.txt                     # Terraform commands reference
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **SNS Topic** (`datacenter-sns-topic`): Notification endpoint for alerts
- **EC2 Instance** (`datacenter-ec2`): Application server to monitor
- **CloudWatch Alarm** (`datacenter-alarm`): CPU utilization monitoring

### Monitoring Architecture:
```
EC2 Instance (datacenter-ec2)
    ↓ (generates metrics)
CloudWatch Metrics (CPUUtilization)
    ↓ (triggers when threshold exceeded)
CloudWatch Alarm (datacenter-alarm)
    ↓ (sends notification)
SNS Topic (datacenter-sns-topic)
    ↓ (delivers alerts)
Subscribers (Email, SMS, etc.)
```

### Key Features:
- ✅ **Automated Monitoring**: Continuous CPU utilization tracking
- ✅ **Threshold-Based Alerts**: Triggers when CPU ≥ 90%
- ✅ **Instant Notifications**: Real-time alerts via SNS
- ✅ **Infrastructure as Code**: Fully managed through Terraform

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with EC2, CloudWatch, and SNS permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Create and Configure Alarm Using CloudWatch Using Terraform/tf-files"
   ```

2. **Initialize Terraform**
   ```bash
   terraform init
   ```

3. **Plan the deployment**
   ```bash
   terraform plan
   ```

4. **Apply the configuration**
   ```bash
   terraform apply
   ```

5. **Verify outputs**
   ```bash
   terraform output
   ```

## 📋 Configuration Details

### main.tf
```hcl
resource "aws_sns_topic" "sns_topic" {
  name = "datacenter-sns-topic"
}

resource "aws_instance" "ec2" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  tags = {
    Name = "datacenter-ec2"
  }
}

resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {
  alarm_name          = "datacenter-alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 90

  dimensions = {
    InstanceId = aws_instance.ec2.id
  }

  alarm_actions = [aws_sns_topic.sns_topic.arn]
}
```

### outputs.tf
```hcl
output "KKE_instance_name" {
  value = aws_instance.ec2.tags["Name"]
}

output "KKE_alarm_name" {
  value = aws_cloudwatch_metric_alarm.cpu_alarm.alarm_name
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **KKE_instance_name**: The name tag of the EC2 instance (`datacenter-ec2`)
- **KKE_alarm_name**: The name of the CloudWatch alarm (`datacenter-alarm`)

## 📊 CloudWatch Alarm Configuration

### Alarm Parameters:
- **Metric**: CPUUtilization from AWS/EC2 namespace
- **Threshold**: 90% CPU utilization
- **Comparison**: Greater than or equal to threshold
- **Period**: 5 minutes (300 seconds)
- **Evaluation Periods**: 1 (immediate trigger)
- **Statistic**: Average CPU usage over the period

### Alarm States:
- **OK**: CPU utilization below 90%
- **ALARM**: CPU utilization at or above 90%
- **INSUFFICIENT_DATA**: Not enough data to evaluate

### Notification Actions:
- **Alarm State**: Sends notification to SNS topic
- **OK State**: No action configured (can be added if needed)

## 🧪 Testing the Alarm

### Subscribe to SNS Topic:
```bash
# Get SNS topic ARN
TOPIC_ARN=$(aws sns list-topics --query 'Topics[?contains(TopicArn, `datacenter-sns-topic`)].TopicArn' --output text)

# Subscribe email to receive notifications
aws sns subscribe \
  --topic-arn "$TOPIC_ARN" \
  --protocol email \
  --notification-endpoint your-email@example.com

# Confirm subscription via email
```

### Generate CPU Load (to trigger alarm):
```bash
# SSH into EC2 instance
aws ec2-instance-connect ssh --instance-id <instance-id>

# Generate CPU load (run multiple processes)
for i in {1..4}; do
  yes > /dev/null &
done

# Monitor CPU usage
top

# Stop CPU load processes
killall yes
```

### Monitor Alarm Status:
```bash
# Check alarm state
aws cloudwatch describe-alarms --alarm-names datacenter-alarm

# View alarm history
aws cloudwatch describe-alarm-history --alarm-name datacenter-alarm
```

## 📈 CloudWatch Metrics and Monitoring

### Available EC2 Metrics:
- **CPUUtilization**: Percentage of CPU usage
- **NetworkIn/Out**: Network traffic in bytes
- **DiskReadOps/WriteOps**: Disk I/O operations
- **StatusCheckFailed**: Instance and system status checks

### Monitoring Best Practices:
- **Multiple Metrics**: Monitor CPU, memory, disk, and network
- **Appropriate Thresholds**: Set realistic thresholds based on workload
- **Multiple Evaluation Periods**: Avoid false alarms from spikes
- **Custom Metrics**: Add application-specific metrics

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Note**: Ensure no critical applications are running on the EC2 instance before destruction.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **CloudWatch** - Monitoring and Observability
- **SNS** - Simple Notification Service
- **EC2** - Elastic Compute Cloud
- **DevOps** - CI/CD Pipelines and Automation
- **Monitoring** - System Performance and Alerting

### About Terraform

**Terraform** is an open-source infrastructure as code software tool created by HashiCorp. It enables users to define and provision data center infrastructure using a high-level configuration language known as HCL (HashiCorp Configuration Language).

#### Key Terraform Benefits:
- **Declarative Configuration**: Define what you want, not how to get there
- **State Management**: Tracks infrastructure state and changes
- **Provider Ecosystem**: Supports 100+ cloud and service providers
- **Plan & Apply**: Preview changes before execution
- **Resource Dependencies**: Automatically handles resource creation order

#### Terraform Workflow:
1. **Write** - Author infrastructure as code
2. **Plan** - Preview changes before applying
3. **Apply** - Provision reproducible infrastructure

## 🔧 CloudWatch Best Practices

### Alarm Configuration:
- **Meaningful Names**: Use descriptive alarm names
- **Appropriate Thresholds**: Set thresholds based on application requirements
- **Multiple Actions**: Configure actions for different alarm states
- **Documentation**: Add descriptions to explain alarm purpose

### Monitoring Strategy:
- **Layered Monitoring**: Monitor at infrastructure, application, and business levels
- **Proactive Alerts**: Set up alerts before issues become critical
- **Alert Fatigue**: Avoid too many low-priority alerts
- **Regular Review**: Periodically review and adjust thresholds

### Cost Optimization:
- **Metric Retention**: Understand CloudWatch data retention periods
- **Custom Metrics**: Use custom metrics judiciously to control costs
- **Detailed Monitoring**: Enable only when necessary
- **Log Management**: Implement log retention policies

## 🔧 Advanced CloudWatch Configurations

### Multi-Metric Alarm:
```hcl
resource "aws_cloudwatch_metric_alarm" "composite_alarm" {
  alarm_name          = "high-cpu-and-memory"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  threshold           = 80

  metric_query {
    id = "m1"
    metric {
      metric_name = "CPUUtilization"
      namespace   = "AWS/EC2"
      period      = 300
      stat        = "Average"
      dimensions = {
        InstanceId = aws_instance.ec2.id
      }
    }
  }
}
```

### Alarm with Multiple Actions:
```hcl
resource "aws_cloudwatch_metric_alarm" "comprehensive_alarm" {
  alarm_name          = "comprehensive-monitoring"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 85

  dimensions = {
    InstanceId = aws_instance.ec2.id
  }

  alarm_actions = [
    aws_sns_topic.sns_topic.arn,
    aws_sns_topic.critical_alerts.arn
  ]

  ok_actions = [
    aws_sns_topic.recovery_notifications.arn
  ]

  insufficient_data_actions = [
    aws_sns_topic.monitoring_issues.arn
  ]
}
```

### Custom Metric Alarm:
```hcl
resource "aws_cloudwatch_metric_alarm" "custom_metric_alarm" {
  alarm_name          = "application-error-rate"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "ErrorRate"
  namespace           = "MyApplication"
  period              = 300
  statistic           = "Average"
  threshold           = 5

  dimensions = {
    Environment = "production"
    Service     = "web-api"
  }

  alarm_actions = [aws_sns_topic.sns_topic.arn]
}
```

## 🔧 Troubleshooting

### Common Issues:
- **Alarm Not Triggering**: Check metric data availability and threshold values
- **No Notifications**: Verify SNS topic subscription and confirmation
- **Insufficient Data**: Ensure EC2 instance is running and generating metrics
- **Permission Errors**: Check IAM permissions for CloudWatch and SNS

### Validation Commands:
```bash
# List CloudWatch alarms
aws cloudwatch describe-alarms

# Get metric statistics
aws cloudwatch get-metric-statistics \
  --namespace AWS/EC2 \
  --metric-name CPUUtilization \
  --dimensions Name=InstanceId,Value=<instance-id> \
  --start-time 2023-01-01T00:00:00Z \
  --end-time 2023-01-01T01:00:00Z \
  --period 300 \
  --statistics Average

# List SNS subscriptions
aws sns list-subscriptions-by-topic --topic-arn <topic-arn>
```

### Debug Steps:
1. **Verify EC2 Instance**: Ensure instance is running and healthy
2. **Check Metrics**: Confirm CloudWatch is receiving metrics
3. **Test SNS Topic**: Send test message to verify notifications
4. **Review Alarm History**: Check alarm state changes and triggers

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS CloudWatch Documentation](https://docs.aws.amazon.com/cloudwatch/)
- [AWS SNS Documentation](https://docs.aws.amazon.com/sns/)
- [CloudWatch Alarms](https://docs.aws.amazon.com/cloudwatch/latest/monitoring/AlarmThatSendsEmail.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Monitoring Best Practices](https://docs.aws.amazon.com/wellarchitected/latest/reliability-pillar/monitor-workload-resources.html)

---

**Note**: This is a learning exercise designed to demonstrate CloudWatch monitoring and alerting using Terraform. Always follow monitoring best practices and test thoroughly in production environments.