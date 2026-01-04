# Implement S3 Lifecycle Management Policy Using Terraform

## 📌 Project Objective

The goal is to use Terraform to provision an AWS S3 bucket with specific data management policies to optimize storage costs. Specifically, you need to:

- **Create an S3 bucket** with the specific unique name `datacenter-lifecycle-18511`
- **Enable Versioning** to keep multiple variants of an object in the bucket
- **Configure Lifecycle Rules** to automatically move objects to cheaper storage (STANDARD_IA) after 30 days and delete them permanently after 365 days

## 📁 Directory Structure

```
Implement S3 Lifecycle Management Policy Using Terraform/
├── Task/
│   └── task.png                 # Task requirements screenshot
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration
│   └── outputs.tf               # Output definitions
├── cmds.txt                     # Terraform commands
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **S3 Bucket** (`datacenter-lifecycle-18511`): Primary storage bucket
- **Versioning Configuration**: Enables object versioning
- **Lifecycle Policy**: Automated cost optimization rules

### Lifecycle Management Strategy:
```
Day 0-29:    STANDARD Storage Class
Day 30-364:  STANDARD_IA Storage Class (cheaper)
Day 365+:    Objects permanently deleted
```

### Key Features:
- ✅ **Cost Optimization**: Automatic transition to cheaper storage
- ✅ **Data Retention**: 365-day retention policy
- ✅ **Version Control**: Multiple object versions maintained
- ✅ **Automated Management**: No manual intervention required

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with S3 permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Implement S3 Lifecycle Management Policy Using Terraform/tf-files"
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
# S3 Bucket Creation
resource "aws_s3_bucket" "b" {
  bucket = "datacenter-lifecycle-18511"
}

# Enable Versioning
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.b.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Lifecycle Configuration
resource "aws_s3_bucket_lifecycle_configuration" "lifecycle_config" {
  bucket = aws_s3_bucket.b.id

  rule {
    id     = "datacenter-lifecycle-rule"
    status = "Enabled"

    # Transition to STANDARD_IA after 30 days
    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }

    # Delete objects after 365 days
    expiration {
      days = 365
    }
  }
}
```

### outputs.tf
```hcl
output "KKE_bucket_name" {
  value       = aws_s3_bucket.b.id
  description = "The name of the created S3 bucket"
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **KKE_bucket_name**: The name of the created S3 bucket (`datacenter-lifecycle-18511`)

## 💰 Cost Optimization Benefits

### Storage Class Comparison:
| Storage Class | Cost (per GB/month) | Use Case |
|---------------|-------------------|----------|
| STANDARD | $0.023 | Frequently accessed data |
| STANDARD_IA | $0.0125 | Infrequently accessed data |

### Estimated Savings:
- **45% cost reduction** after 30 days when objects move to STANDARD_IA
- **100% cost elimination** after 365 days when objects are deleted
- **Automatic management** reduces operational overhead

## 📊 Lifecycle Policy Details

### Rule Configuration:
- **Rule ID**: `datacenter-lifecycle-rule`
- **Status**: Enabled
- **Scope**: All objects in the bucket

### Transitions:
1. **Day 0-29**: Objects remain in STANDARD storage class
2. **Day 30**: Objects automatically transition to STANDARD_IA
3. **Day 365**: Objects are permanently deleted

### Versioning Impact:
- **Current Versions**: Follow the lifecycle rules
- **Non-Current Versions**: Can have separate lifecycle rules (not configured in this example)
- **Delete Markers**: Created when objects are deleted

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Warning**: This will delete the S3 bucket and all its contents permanently.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **S3** - Object Storage and Data Management
- **Cost Optimization** - Cloud Financial Management
- **Data Lifecycle** - Storage Management Strategies
- **DevOps** - CI/CD Pipelines and Automation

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

## 🔧 S3 Lifecycle Best Practices

### Policy Design:
- **Analyze Access Patterns**: Understand how frequently data is accessed
- **Cost-Benefit Analysis**: Calculate savings vs. retrieval costs
- **Gradual Transitions**: Use multiple storage classes for optimal savings
- **Version Management**: Consider lifecycle rules for non-current versions

### Storage Classes:
- **STANDARD**: Frequently accessed data
- **STANDARD_IA**: Infrequently accessed data (30-day minimum)
- **GLACIER**: Long-term archival (90-day minimum)
- **DEEP_ARCHIVE**: Lowest cost archival (180-day minimum)

### Monitoring:
- **CloudWatch Metrics**: Monitor storage usage and costs
- **S3 Analytics**: Analyze access patterns
- **Cost Reports**: Track savings from lifecycle policies
- **Alerts**: Set up notifications for unusual activity

## 🔧 Advanced Lifecycle Configurations

### Multi-Tier Strategy:
```hcl
# Example of more complex lifecycle rules
transition {
  days          = 30
  storage_class = "STANDARD_IA"
}

transition {
  days          = 90
  storage_class = "GLACIER"
}

transition {
  days          = 180
  storage_class = "DEEP_ARCHIVE"
}
```

### Version-Specific Rules:
```hcl
# Rules for non-current versions
noncurrent_version_transition {
  noncurrent_days = 30
  storage_class   = "STANDARD_IA"
}

noncurrent_version_expiration {
  noncurrent_days = 90
}
```

## 🔧 Troubleshooting

### Common Issues:
- **Bucket Name Conflicts**: S3 bucket names must be globally unique
- **Minimum Storage Duration**: STANDARD_IA has 30-day minimum billing
- **Retrieval Costs**: Consider costs when accessing IA storage
- **Version Accumulation**: Monitor version counts to avoid unexpected costs

### Validation Commands:
```bash
# Check bucket lifecycle configuration
aws s3api get-bucket-lifecycle-configuration --bucket datacenter-lifecycle-18511

# Check versioning status
aws s3api get-bucket-versioning --bucket datacenter-lifecycle-18511

# Monitor storage metrics
aws cloudwatch get-metric-statistics --namespace AWS/S3 --metric-name BucketSizeBytes
```

### Testing Lifecycle Rules:
- **Upload Test Objects**: Create objects with different timestamps
- **Monitor Transitions**: Check storage class changes over time
- **Cost Analysis**: Review billing reports for savings
- **Access Testing**: Verify retrieval performance from IA storage

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS S3 Documentation](https://docs.aws.amazon.com/s3/)
- [S3 Lifecycle Management](https://docs.aws.amazon.com/s3/latest/userguide/object-lifecycle-mgmt.html)
- [S3 Storage Classes](https://docs.aws.amazon.com/s3/latest/userguide/storage-class-intro.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Cost Optimization](https://aws.amazon.com/s3/cost-optimization/)

---

**Note**: This is a learning exercise designed to demonstrate S3 lifecycle management and cost optimization using Terraform. Always test lifecycle policies thoroughly and monitor costs in production environments.