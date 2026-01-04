# Configure CloudWatch to Trigger SNS Alerts Using Terraform

## 📌 Task Objective

The objective of this task is to implement automated monitoring and alerting for EC2 instances by integrating Amazon CloudWatch with Amazon SNS using Terraform. This includes creating an SNS topic to receive notifications, configuring a CloudWatch alarm to monitor EC2 CPU utilization, and ensuring that alerts are triggered and delivered whenever CPU usage exceeds the defined threshold. All resources must be provisioned through Infrastructure as Code using the existing main.tf, with key resource names exposed via Terraform outputs, to ensure consistent monitoring, timely notifications, and adherence to AWS operational best practices.

## 📁 Directory Structure

```
Configure CloudWatch to Trigger SNS Alerts Using Terraform/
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
- **SNS Topic** (`xfusion-sns-topic`): Notification delivery endpoint
- **CloudWatch Alarm** (`xfusion-cpu-alarm`): CPU utilization monitoring alarm

### Monitoring Architecture:
```
EC2 Instances (All in Account)
    ↓ (generate metrics)
CloudWatch Metrics (CPUUtilization)
    ↓ (triggers when threshold exceeded)
CloudWatch Alarm (xfusion-cpu-alarm)
    ↓ (sends notification)
SNS Topic (xfusion-sns-topic)
    ↓ (delivers alerts)
Subscribers (Email, SMS, SQS, etc.)
```

### Key Features:
- ✅ **Account-Wide Monitoring**: Monitors all EC2 instances in the account
- ✅ **Threshold-Based Alerts**: Triggers when CPU > 80% for 2 consecutive periods
- ✅ **Automated Notifications**: Real-time alerts via SNS
- ✅ **Configurable Actions**: Easily extensible notification actions

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with CloudWatch and SNS permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Configure CloudWatch to Trigger SNS Alerts Using Terraform/tf-files"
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

  alarm_actions = [aws_sns_topic.xfusion_sns.arn]
}
```

### outputs.tf
```hcl
output "KKE_sns_topic_name" {
  value       = aws_sns_topic.xfusion_sns.name
  description = "The name of the SNS topic"
}

output "KKE_cloudwatch_alarm_name" {
  value       = aws_cloudwatch_metric_alarm.xfusion_cpu_alarm.alarm_name
  description = "The name of the CloudWatch alarm"
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **KKE_sns_topic_name**: The name of the SNS topic (`xfusion-sns-topic`)
- **KKE_cloudwatch_alarm_name**: The name of the CloudWatch alarm (`xfusion-cpu-alarm`)

## 📊 CloudWatch Alarm Configuration

### Alarm Parameters:
- **Metric**: CPUUtilization from AWS/EC2 namespace
- **Threshold**: 80% CPU utilization
- **Comparison**: Greater than threshold
- **Period**: 1 minute (60 seconds)
- **Evaluation Periods**: 2 consecutive periods
- **Statistic**: Average CPU usage over the period
- **Scope**: All EC2 instances in the account (no specific dimensions)

### Alarm Behavior:
- **Trigger Condition**: CPU > 80% for 2 consecutive minutes
- **Action**: Send notification to SNS topic
- **State Changes**: OK → ALARM → OK based on CPU levels

## 🔔 Setting Up Notifications

### Subscribe to SNS Topic:
```bash
# Get SNS topic ARN
TOPIC_ARN=$(aws sns list-topics --query 'Topics[?contains(TopicArn, `xfusion-sns-topic`)].TopicArn' --output text)

# Subscribe email to receive notifications
aws sns subscribe \
  --topic-arn "$TOPIC_ARN" \
  --protocol email \
  --notification-endpoint your-email@example.com

# Subscribe SMS (optional)
aws sns subscribe \
  --topic-arn "$TOPIC_ARN" \
  --protocol sms \
  --notification-endpoint +1234567890
```

### Confirm Subscription:
- **Email**: Check inbox and click confirmation link
- **SMS**: Reply "YES" to confirmation message

## 🧪 Testing the Alarm

### Create Test EC2 Instance:
```bash
# Launch a test instance
aws ec2 run-instances \
  --image-id ami-0c02fb55956c7d316 \
  --instance-type t2.micro \
  --key-name your-key-pair \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=test-cpu-alarm}]'
```

### Generate CPU Load:
```bash
# SSH into the instance
ssh -i your-key.pem ec2-user@<instance-public-ip>

# Generate high CPU load
stress --cpu 2 --timeout 300s

# Or use a simple CPU intensive loop
for i in {1..2}; do
  yes > /dev/null &
done

# Monitor CPU usage
top

# Stop the load
killall yes
# or
killall stress
```

### Monitor Alarm Status:
```bash
# Check alarm state
aws cloudwatch describe-alarms --alarm-names xfusion-cpu-alarm

# View alarm history
aws cloudwatch describe-alarm-history --alarm-name xfusion-cpu-alarm

# Get current CPU metrics
aws cloudwatch get-metric-statistics \
  --namespace AWS/EC2 \
  --metric-name CPUUtilization \
  --start-time $(date -u -d '10 minutes ago' +%Y-%m-%dT%H:%M:%S) \
  --end-time $(date -u +%Y-%m-%dT%H:%M:%S) \
  --period 60 \
  --statistics Average
```

## 📈 Monitoring Scope

### Account-Wide Monitoring:
- **No Dimensions**: Alarm monitors all EC2 instances in the account
- **Aggregate Metrics**: Triggers based on any instance exceeding threshold
- **Scalable**: Automatically includes new instances without configuration changes

### Instance-Specific Monitoring (Optional):
To monitor a specific instance, add dimensions to the alarm:
```hcl
resource "aws_cloudwatch_metric_alarm" "instance_specific_alarm" {
  # ... other configuration ...
  
  dimensions = {
    InstanceId = "i-1234567890abcdef0"
  }
}
```

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Note**: Ensure you unsubscribe from SNS notifications before destroying resources to avoid orphaned subscriptions.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **CloudWatch** - Monitoring and Observability
- **SNS** - Simple Notification Service
- **EC2** - Elastic Compute Cloud
- **DevOps** - CI/CD Pipelines and Automation
- **Alerting** - Proactive System Monitoring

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

## 🔧 CloudWatch Alerting Best Practices

### Alarm Configuration:
- **Meaningful Names**: Use descriptive alarm names that indicate purpose
- **Appropriate Thresholds**: Set realistic thresholds based on workload patterns
- **Multiple Evaluation Periods**: Use 2+ periods to avoid false alarms from spikes
- **Clear Descriptions**: Document what the alarm monitors and why

### Notification Strategy:
- **Multiple Channels**: Use email, SMS, and integration endpoints
- **Escalation Paths**: Configure different actions for different severity levels
- **On-Call Integration**: Integrate with PagerDuty, Opsgenie, or similar tools
- **Documentation**: Include runbooks and troubleshooting guides

### Monitoring Coverage:
- **Key Metrics**: Monitor CPU, memory, disk, and network
- **Application Metrics**: Include custom application-specific metrics
- **Infrastructure Health**: Monitor system-level health indicators
- **Business Metrics**: Track business-critical performance indicators

## 🔧 Advanced Configurations

### Multi-Action Alarm:
```hcl
resource "aws_cloudwatch_metric_alarm" "comprehensive_alarm" {
  alarm_name          = "comprehensive-cpu-alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "60"
  statistic           = "Average"
  threshold           = "80"

  alarm_actions = [
    aws_sns_topic.xfusion_sns.arn,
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

### Instance-Specific Alarm:
```hcl
resource "aws_cloudwatch_metric_alarm" "instance_cpu_alarm" {
  alarm_name          = "instance-specific-cpu-alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "3"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = "300"
  statistic           = "Average"
  threshold           = "85"

  dimensions = {
    InstanceId = aws_instance.web_server.id
  }

  alarm_actions = [aws_sns_topic.xfusion_sns.arn]
}
```

### Composite Alarm:
```hcl
resource "aws_cloudwatch_composite_alarm" "system_health" {
  alarm_name        = "system-health-composite"
  alarm_description = "Composite alarm for overall system health"

  alarm_rule = join(" OR ", [
    "ALARM(${aws_cloudwatch_metric_alarm.xfusion_cpu_alarm.alarm_name})",
    "ALARM(${aws_cloudwatch_metric_alarm.memory_alarm.alarm_name})",
    "ALARM(${aws_cloudwatch_metric_alarm.disk_alarm.alarm_name})"
  ])

  actions_enabled = true
  alarm_actions   = [aws_sns_topic.xfusion_sns.arn]
}
```

## 🔧 Troubleshooting

### Common Issues:
- **No Notifications**: Check SNS subscription confirmation status
- **Alarm Not Triggering**: Verify metric data availability and threshold values
- **False Alarms**: Adjust evaluation periods or threshold values
- **Permission Errors**: Ensure CloudWatch can publish to SNS topic

### Validation Commands:
```bash
# List CloudWatch alarms
aws cloudwatch describe-alarms

# Check SNS topic and subscriptions
aws sns list-topics
aws sns list-subscriptions-by-topic --topic-arn <topic-arn>

# Test SNS notification
aws sns publish \
  --topic-arn <topic-arn> \
  --message "Test notification from CloudWatch alarm"

# View CloudWatch metrics
aws cloudwatch list-metrics --namespace AWS/EC2
```

### Debug Steps:
1. **Verify Resources**: Ensure SNS topic and CloudWatch alarm exist
2. **Check Subscriptions**: Confirm SNS subscriptions are confirmed
3. **Test Notifications**: Send test message through SNS
4. **Monitor Metrics**: Verify CloudWatch is receiving EC2 metrics
5. **Review Alarm History**: Check alarm state changes and triggers

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS CloudWatch Documentation](https://docs.aws.amazon.com/cloudwatch/)
- [AWS SNS Documentation](https://docs.aws.amazon.com/sns/)
- [CloudWatch Alarms Guide](https://docs.aws.amazon.com/cloudwatch/latest/monitoring/AlarmThatSendsEmail.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Monitoring Best Practices](https://docs.aws.amazon.com/wellarchitected/latest/reliability-pillar/monitor-workload-resources.html)

---

**Note**: This is a learning exercise designed to demonstrate CloudWatch and SNS integration using Terraform. Always follow monitoring best practices and test thoroughly in production environments.