# Integrate SNS with SQS for Messaging Using Terraform

## 📌 Task Objective

The objective of this task is to provision an AWS-based messaging architecture using Terraform by creating an Amazon SNS topic and an Amazon SQS queue, and configuring them such that the SQS queue is subscribed to the SNS topic. This ensures that any message published to the SNS topic is automatically delivered to the SQS queue. The infrastructure must be defined using Terraform with the SNS topic and SQS queue resources declared in a single main.tf file, and key resource details (SNS topic ARN and SQS queue URL) exposed through outputs for verification and reuse.

## 📁 Directory Structure

```
Integrate SNS with SQS for Messaging Using Terraform/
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
- **SNS Topic** (`nautilus_topic`): Message publisher endpoint
- **SQS Queue** (`nautilus_queue`): Message consumer queue
- **SNS Subscription** (`topic_subscription`): Links SNS topic to SQS queue

### Messaging Architecture:
```
Publisher → SNS Topic → SQS Queue → Consumer
           (nautilus-sns-topic)   (nautilus-sqs-queue)
```

### Key Features:
- ✅ **Decoupled Architecture**: Publishers and consumers are independent
- ✅ **Reliable Delivery**: Messages are persisted in SQS queue
- ✅ **Scalable**: Multiple consumers can process messages
- ✅ **Fan-out Pattern**: One SNS topic can deliver to multiple SQS queues

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with SNS and SQS permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Integrate SNS with SQS for Messaging Using Terraform/tf-files"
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
   terraform apply -auto-approve
   ```

5. **Verify outputs**
   ```bash
   terraform output
   ```

## 📋 Configuration Details

### main.tf
```hcl
resource "aws_sns_topic" "nautilus_topic" {
  name = "nautilus-sns-topic"
}

resource "aws_sqs_queue" "nautilus_queue" {
  name = "nautilus-sqs-queue"
}

resource "aws_sns_topic_subscription" "topic_subscription" {
  topic_arn = aws_sns_topic.nautilus_topic.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.nautilus_queue.arn
}
```

### outputs.tf
```hcl
output "kke_sns_topic_arn" {
  value = aws_sns_topic.nautilus_topic.arn
}

output "kke_sqs_queue_url" {
  value = aws_sqs_queue.nautilus_queue.url
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **kke_sns_topic_arn**: The ARN of the created SNS topic
- **kke_sqs_queue_url**: The URL of the created SQS queue

## 📨 Testing the Integration

### Publish Message to SNS:
```bash
# Using AWS CLI
aws sns publish \
  --topic-arn "arn:aws:sns:region:account:nautilus-sns-topic" \
  --message "Hello from SNS!"
```

### Receive Message from SQS:
```bash
# Using AWS CLI
aws sqs receive-message \
  --queue-url "https://sqs.region.amazonaws.com/account/nautilus-sqs-queue"
```

### Verify Message Flow:
1. **Publish** a message to the SNS topic
2. **Check** the SQS queue for the delivered message
3. **Confirm** message content and metadata

## 🔧 Message Flow Architecture

### Step-by-Step Process:
1. **Application publishes** message to SNS topic
2. **SNS receives** the message and identifies subscribers
3. **SNS delivers** message to subscribed SQS queue
4. **SQS stores** message until consumer retrieves it
5. **Consumer processes** message and deletes from queue

### Benefits:
- **Asynchronous Processing**: Decouples producers from consumers
- **Reliability**: Messages persist in SQS until processed
- **Scalability**: Multiple consumers can process messages in parallel
- **Fault Tolerance**: Failed message processing can be retried

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy -auto-approve
```

**Note**: Ensure all messages are processed before destroying the infrastructure.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **SNS** - Simple Notification Service
- **SQS** - Simple Queue Service
- **Messaging Patterns** - Pub/Sub and Queue-based architectures
- **DevOps** - CI/CD Pipelines and Automation
- **Microservices** - Distributed System Communication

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

## 🔧 SNS and SQS Best Practices

### SNS Configuration:
- **Topic Naming**: Use descriptive, consistent naming conventions
- **Access Policies**: Implement least-privilege access controls
- **Delivery Policies**: Configure retry and dead letter handling
- **Encryption**: Enable encryption in transit and at rest

### SQS Configuration:
- **Queue Types**: Choose between Standard and FIFO queues
- **Visibility Timeout**: Set appropriate timeout for message processing
- **Dead Letter Queues**: Configure for failed message handling
- **Message Retention**: Set retention period based on requirements

### Integration Patterns:
- **Fan-out**: One SNS topic to multiple SQS queues
- **Message Filtering**: Use SNS message filtering for targeted delivery
- **Batch Processing**: Process multiple messages together for efficiency
- **Error Handling**: Implement retry logic and dead letter queues

## 🔧 Advanced Configurations

### SNS Topic with Encryption:
```hcl
resource "aws_sns_topic" "encrypted_topic" {
  name              = "encrypted-topic"
  kms_master_key_id = "alias/aws/sns"
}
```

### SQS Queue with Dead Letter Queue:
```hcl
resource "aws_sqs_queue" "dlq" {
  name = "dead-letter-queue"
}

resource "aws_sqs_queue" "main_queue" {
  name                       = "main-queue"
  visibility_timeout_seconds = 300
  
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq.arn
    maxReceiveCount     = 3
  })
}
```

### Message Filtering:
```hcl
resource "aws_sns_topic_subscription" "filtered_subscription" {
  topic_arn = aws_sns_topic.nautilus_topic.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.nautilus_queue.arn
  
  filter_policy = jsonencode({
    event_type = ["order", "payment"]
  })
}
```

## 🔧 Troubleshooting

### Common Issues:
- **Permission Denied**: Ensure SNS has permission to deliver to SQS
- **Message Not Delivered**: Check subscription configuration and filters
- **Queue Not Receiving**: Verify topic ARN and queue ARN in subscription
- **Access Denied**: Check IAM policies for SNS and SQS operations

### Validation Commands:
```bash
# List SNS topics
aws sns list-topics

# List SQS queues
aws sqs list-queues

# Check subscription status
aws sns list-subscriptions-by-topic --topic-arn <topic-arn>

# Monitor queue attributes
aws sqs get-queue-attributes --queue-url <queue-url> --attribute-names All
```

### Debugging Steps:
1. **Verify Resources**: Ensure SNS topic and SQS queue exist
2. **Check Subscription**: Confirm subscription is active and confirmed
3. **Test Permissions**: Verify SNS can deliver to SQS queue
4. **Monitor Metrics**: Use CloudWatch to track message flow

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS SNS Documentation](https://docs.aws.amazon.com/sns/)
- [AWS SQS Documentation](https://docs.aws.amazon.com/sqs/)
- [SNS-SQS Integration Guide](https://docs.aws.amazon.com/sns/latest/dg/sns-sqs-as-subscriber.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Messaging Best Practices](https://docs.aws.amazon.com/wellarchitected/latest/reliability-pillar/rel_mitigate_interaction_failure_loosely_coupled_system.html)

---

**Note**: This is a learning exercise designed to demonstrate AWS messaging services integration using Terraform. Always follow security best practices and test thoroughly in production environments.