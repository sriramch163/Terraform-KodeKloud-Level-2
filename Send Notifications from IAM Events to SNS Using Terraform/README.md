# Send Notifications from IAM Events to SNS Using Terraform

## 📌 Task Objective

The objective of this task is to implement secure, role-based access control for Amazon SNS using Terraform by provisioning all required resources through Infrastructure as Code. Specifically, the task aims to:

- **Create an Amazon SNS topic** to enable message publishing
- **Configure an IAM role** that can be assumed by EC2 instances
- **Define and attach an IAM policy** that grants permission to publish messages to the SNS topic
- **Centralize resource naming** using Terraform locals for consistency and maintainability
- **Expose the names** of the created SNS topic, IAM role, and IAM policy through Terraform outputs
- **Ensure the entire configuration** is managed using the existing main.tf, along with locals.tf and outputs.tf, and validated by a clean terraform plan with no pending changes

This setup ensures secure inter-service communication by allowing EC2 instances to publish messages to SNS using IAM roles and least-privilege permissions, following Terraform best practices.

## 📁 Directory Structure

```
Send Notifications from IAM Events to SNS Using Terraform/
├── Task/
│   ├── task - 1.1.png           # Task requirements screenshot (part 1)
│   └── task - 1.2.png           # Task requirements screenshot (part 2)
├── tf-files/
│   ├── locals.tf                # Local values for resource naming
│   ├── main.tf                  # Main Terraform configuration
│   └── outputs.tf               # Output definitions
├── cmds.txt                     # Terraform commands reference
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **SNS Topic** (`datacenter-sns-topic`): Message publishing endpoint
- **IAM Role** (`datacenter-sns-role`): Service role for EC2 instances
- **IAM Policy** (`datacenter-sns-policy`): SNS publish permissions policy
- **Policy Attachment**: Links the policy to the role

### Messaging Architecture:
```
EC2 Instance → Assumes → IAM Role (datacenter-sns-role)
                            ↓ (has attached)
                        IAM Policy (datacenter-sns-policy)
                            ↓ (grants sns:Publish)
                        SNS Topic (datacenter-sns-topic)
                            ↓ (delivers messages)
                        Subscribers (Email, SQS, etc.)
```

### Key Features:
- ✅ **Centralized Naming**: Uses Terraform locals for consistency
- ✅ **Least Privilege**: Only grants SNS publish permissions
- ✅ **Resource-Specific**: Access limited to specific SNS topic ARN
- ✅ **Modular Design**: Separated configuration files for maintainability

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with SNS and IAM permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Send Notifications from IAM Events to SNS Using Terraform/tf-files"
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

### locals.tf
```hcl
locals {
  KKE_SNS_TOPIC_NAME = "datacenter-sns-topic"
  KKE_ROLE_NAME      = "datacenter-sns-role"
  KKE_POLICY_NAME    = "datacenter-sns-policy"
}
```

### main.tf
```hcl
resource "aws_sns_topic" "topic" {
  name = local.KKE_SNS_TOPIC_NAME
}

resource "aws_iam_role" "role" {
  name = local.KKE_ROLE_NAME

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "policy" {
  name        = local.KKE_POLICY_NAME
  description = "Policy to allow publishing to the datacenter SNS topic"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "sns:Publish"
        Effect   = "Allow"
        Resource = aws_sns_topic.topic.arn
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.role.name
  policy_arn = aws_iam_policy.policy.arn
}
```

### outputs.tf
```hcl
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
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **kke_sns_topic_name**: The name of the created SNS topic (`datacenter-sns-topic`)
- **kke_role_name**: The name of the created IAM role (`datacenter-sns-role`)
- **kke_policy_name**: The name of the created IAM policy (`datacenter-sns-policy`)

## 📨 Testing SNS Publishing

### Create Instance Profile (if needed):
```bash
aws iam create-instance-profile --instance-profile-name datacenter-sns-profile
aws iam add-role-to-instance-profile --instance-profile-name datacenter-sns-profile --role-name datacenter-sns-role
```

### Test SNS Publishing (from EC2 with attached role):
```bash
# Get SNS topic ARN
TOPIC_ARN=$(aws sns list-topics --query 'Topics[?contains(TopicArn, `datacenter-sns-topic`)].TopicArn' --output text)

# Publish message (should work)
aws sns publish \
  --topic-arn "$TOPIC_ARN" \
  --message "Test notification from EC2 instance"

# Subscribe to topic for testing (optional)
aws sns subscribe \
  --topic-arn "$TOPIC_ARN" \
  --protocol email \
  --notification-endpoint your-email@example.com
```

### Test Restricted Actions (should fail):
```bash
# Try to delete topic (should fail with AccessDenied)
aws sns delete-topic --topic-arn "$TOPIC_ARN"

# Try to create subscription (should fail with AccessDenied)
aws sns subscribe --topic-arn "$TOPIC_ARN" --protocol sqs --notification-endpoint arn:aws:sqs:region:account:queue
```

## 🔐 IAM Policy Permissions

### Granted Permissions:
- **sns:Publish**: Publish messages to the specific SNS topic

### Restricted Actions:
- **Topic Management**: CreateTopic, DeleteTopic, SetTopicAttributes
- **Subscription Management**: Subscribe, Unsubscribe, ConfirmSubscription
- **Other Topics**: Access limited to specific topic ARN only

### Use Cases:
- **Application Notifications**: Send alerts from applications
- **System Events**: Notify about system status changes
- **Error Reporting**: Send error notifications to administrators
- **Monitoring Alerts**: Trigger notifications from monitoring systems

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Note**: Ensure no critical notifications are being sent before destroying the infrastructure.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **SNS** - Simple Notification Service
- **IAM** - Identity and Access Management
- **Messaging Patterns** - Event-driven architectures
- **DevOps** - CI/CD Pipelines and Automation
- **Security** - Cloud Security Best Practices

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

## 🔧 Terraform Locals Best Practices

### Benefits of Using Locals:
- **Centralized Configuration**: Single source of truth for values
- **Consistency**: Ensures consistent naming across resources
- **Maintainability**: Easy to update values in one place
- **Readability**: Makes configuration more readable and self-documenting

### Local Values Usage:
```hcl
locals {
  # Environment-specific naming
  environment = "production"
  project     = "datacenter"
  
  # Computed values
  common_tags = {
    Environment = local.environment
    Project     = local.project
    ManagedBy   = "terraform"
  }
  
  # Resource naming patterns
  sns_topic_name = "${local.project}-${local.environment}-notifications"
}
```

### When to Use Locals:
- **Repeated Values**: Values used multiple times in configuration
- **Computed Values**: Complex expressions or concatenations
- **Environment Variables**: Environment-specific configurations
- **Common Tags**: Standardized resource tagging

## 🔧 SNS Best Practices

### Topic Configuration:
- **Descriptive Names**: Use clear, consistent naming conventions
- **Encryption**: Enable encryption in transit and at rest
- **Access Policies**: Implement least-privilege access controls
- **Dead Letter Queues**: Configure for failed message handling

### Message Publishing:
- **Message Structure**: Use consistent JSON message formats
- **Message Attributes**: Include metadata for message filtering
- **Error Handling**: Implement retry logic for failed publishes
- **Rate Limiting**: Consider message rate limits and throttling

### Subscription Management:
- **Protocol Selection**: Choose appropriate protocols (email, SQS, HTTP)
- **Message Filtering**: Use subscription filters for targeted delivery
- **Confirmation**: Handle subscription confirmations properly
- **Monitoring**: Track delivery success and failure rates

## 🔧 Advanced Configurations

### SNS Topic with Encryption:
```hcl
resource "aws_sns_topic" "encrypted_topic" {
  name              = local.KKE_SNS_TOPIC_NAME
  kms_master_key_id = "alias/aws/sns"
  
  tags = local.common_tags
}
```

### Cross-Account SNS Access:
```hcl
resource "aws_sns_topic_policy" "cross_account" {
  arn = aws_sns_topic.topic.arn

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::ACCOUNT-ID:root"
        }
        Action   = "sns:Publish"
        Resource = aws_sns_topic.topic.arn
      }
    ]
  })
}
```

### Conditional IAM Policy:
```hcl
resource "aws_iam_policy" "conditional_policy" {
  name = local.KKE_POLICY_NAME

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "sns:Publish"
        Effect   = "Allow"
        Resource = aws_sns_topic.topic.arn
        Condition = {
          StringEquals = {
            "aws:RequestedRegion" = "us-east-1"
          }
        }
      }
    ]
  })
}
```

## 🔧 Troubleshooting

### Common Issues:
- **Topic Already Exists**: SNS topic names must be unique within region
- **Permission Denied**: Ensure IAM permissions for SNS operations
- **Message Delivery Failures**: Check subscription endpoints and confirmations
- **Policy Syntax Errors**: Validate JSON policy documents

### Validation Commands:
```bash
# List SNS topics
aws sns list-topics

# Get topic attributes
aws sns get-topic-attributes --topic-arn <topic-arn>

# List IAM roles
aws iam list-roles --query 'Roles[?RoleName==`datacenter-sns-role`]'

# Test message publishing
aws sns publish --topic-arn <topic-arn> --message "Test message"
```

### Debug Steps:
1. **Verify Resource Creation**: Check resources exist in AWS Console
2. **Test IAM Permissions**: Assume role and test SNS operations
3. **Check Policy Attachment**: Confirm policy is attached to role
4. **Validate Topic Access**: Test message publishing with correct permissions

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS SNS Documentation](https://docs.aws.amazon.com/sns/)
- [AWS IAM Documentation](https://docs.aws.amazon.com/iam/)
- [Terraform Locals](https://www.terraform.io/docs/language/values/locals.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [SNS Best Practices](https://docs.aws.amazon.com/sns/latest/dg/sns-best-practices.html)

---

**Note**: This is a learning exercise designed to demonstrate secure SNS access control using Terraform and IAM. Always follow security best practices and test thoroughly in production environments.