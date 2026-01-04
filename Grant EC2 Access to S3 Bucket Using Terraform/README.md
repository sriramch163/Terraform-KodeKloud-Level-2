# Grant EC2 Access to S3 Bucket Using Terraform

## 📌 Project Objective

**Objective**: To provision a secure, automated infrastructure stack on AWS using Terraform. The goal is to deploy an EC2 instance (xfusion-ec2) capable of securely uploading logs to a specific S3 bucket (xfusion-logs-32229). This requires creating a custom IAM Role and Policy with least-privilege permissions (s3:PutObject) and attaching this identity to the EC2 instance via an Instance Profile, ensuring no long-term credentials are stored on the server.

## 📁 Directory Structure

```
Grant EC2 Access to S3 Bucket Using Terraform/
├── Task/
│   └── task.png                 # Task requirements screenshot
├── tf-files/
│   ├── data.tf                  # Data sources (AMI lookup)
│   ├── main.tf                  # Main Terraform configuration
│   ├── variables.tf             # Variable definitions
│   └── terraform.tfvars         # Variable value assignments
├── cmds.txt                     # Terraform commands reference
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **S3 Bucket** (`logs_bucket`): Storage for application logs
- **IAM Role** (`ec2_role`): Service role for EC2 instance
- **IAM Policy** (`s3_access_policy`): Least-privilege S3 access policy
- **IAM Instance Profile** (`ec2_profile`): Links IAM role to EC2 instance
- **EC2 Instance** (`web`): Amazon Linux 2 instance with S3 access

### Security Architecture:
```
EC2 Instance (xfusion-ec2)
    ↓ (assumes)
IAM Role (xfusion-role)
    ↓ (has policy)
IAM Policy (xfusion-access-policy)
    ↓ (grants)
S3:PutObject → S3 Bucket (xfusion-logs-32229)
```

### Key Security Features:
- ✅ **Least Privilege**: Only `s3:PutObject` permission granted
- ✅ **No Hardcoded Credentials**: Uses IAM roles for authentication
- ✅ **Resource-Specific Access**: Policy scoped to specific S3 bucket
- ✅ **Temporary Credentials**: AWS STS provides rotating credentials

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with EC2, S3, and IAM permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Grant EC2 Access to S3 Bucket Using Terraform/tf-files"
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

5. **Test S3 access from EC2**
   ```bash
   # SSH into the EC2 instance and test
   aws s3 cp test.log s3://xfusion-logs-32229/
   ```

## 📋 Configuration Details

### data.tf
```hcl
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
```

### main.tf
```hcl
# S3 Bucket for logs
resource "aws_s3_bucket" "logs_bucket" {
  bucket        = var.KKE_BUCKET_NAME
  force_destroy = true
}

# IAM Role for EC2
resource "aws_iam_role" "ec2_role" {
  name = var.KKE_ROLE_NAME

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

# IAM Policy with least privilege
resource "aws_iam_policy" "s3_access_policy" {
  name        = var.KKE_POLICY_NAME
  description = "Allow S3 PutObject"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "s3:PutObject"
        Effect   = "Allow"
        Resource = "${aws_s3_bucket.logs_bucket.arn}/*"
      },
    ]
  })
}

# Attach policy to role
resource "aws_iam_role_policy_attachment" "attach_s3_access" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.s3_access_policy.arn
}

# Instance profile for EC2
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "${var.KKE_ROLE_NAME}-profile"
  role = aws_iam_role.ec2_role.name
}

# EC2 Instance with IAM role
resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux_2.id
  instance_type = "t2.micro"

  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  tags = {
    Name = "xfusion-ec2"
  }
}
```

### variables.tf
```hcl
variable "region" {
  description = "AWS Region"
  default     = "us-east-1"
}

variable "KKE_BUCKET_NAME" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "KKE_POLICY_NAME" {
  description = "The name of the IAM policy"
  type        = string
}

variable "KKE_ROLE_NAME" {
  description = "The name of the IAM role"
  type        = string
}
```

### terraform.tfvars
```hcl
KKE_BUCKET_NAME = "xfusion-logs-32229"
KKE_POLICY_NAME = "xfusion-access-policy"
KKE_ROLE_NAME   = "xfusion-role"
```

## 🎯 Testing S3 Access

### From EC2 Instance:
```bash
# Connect to EC2 instance
aws ec2-instance-connect ssh --instance-id <instance-id>

# Test S3 upload (should work)
echo "Test log entry" > test.log
aws s3 cp test.log s3://xfusion-logs-32229/

# Test S3 list (should fail - no permission)
aws s3 ls s3://xfusion-logs-32229/

# Test S3 download (should fail - no permission)
aws s3 cp s3://xfusion-logs-32229/test.log ./downloaded.log
```

## 🛡️ Security Best Practices

### IAM Least Privilege:
- **Single Action**: Only `s3:PutObject` permission granted
- **Resource Scoped**: Access limited to specific bucket path
- **No Wildcards**: Precise resource ARN specification
- **Time-Limited**: STS provides temporary credentials

### Role-Based Access:
- **No Static Keys**: Eliminates long-term credential storage
- **Automatic Rotation**: AWS handles credential lifecycle
- **Audit Trail**: CloudTrail logs all API calls
- **Cross-Service**: Secure service-to-service communication

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy -auto-approve
```

**Note**: The S3 bucket has `force_destroy = true` to allow deletion with objects.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **IAM** - Identity and Access Management
- **EC2** - Elastic Compute Cloud
- **S3** - Simple Storage Service
- **Security** - Cloud Security Best Practices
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

## 🔧 IAM Best Practices

### Policy Design:
- **Principle of Least Privilege**: Grant minimum required permissions
- **Resource-Specific**: Use specific ARNs instead of wildcards
- **Action-Specific**: Grant only necessary actions
- **Condition-Based**: Add conditions for enhanced security

### Role Management:
- **Service Roles**: Use for AWS service authentication
- **Cross-Account**: Enable secure cross-account access
- **Temporary Access**: Prefer roles over users for applications
- **Regular Audits**: Review and rotate permissions regularly

### Instance Profiles:
- **One-to-One Mapping**: Each profile should have one role
- **Descriptive Naming**: Use clear, consistent naming conventions
- **Version Control**: Track changes in infrastructure code
- **Testing**: Validate permissions in non-production environments

## 🔧 Troubleshooting

### Common Issues:
- **Permission Denied**: Check IAM policy and resource ARNs
- **Instance Profile Not Found**: Ensure profile is attached to EC2
- **S3 Access Denied**: Verify bucket name and policy permissions
- **Role Assumption Failed**: Check trust policy configuration

### Validation Commands:
```bash
# Check instance profile
aws ec2 describe-instances --instance-ids <instance-id>

# Test IAM role
aws sts get-caller-identity

# Validate S3 permissions
aws s3api head-bucket --bucket xfusion-logs-32229
```

### Debug Steps:
1. **Verify IAM Role**: Check role exists and has correct trust policy
2. **Check Policy**: Ensure policy has correct permissions and resources
3. **Validate Attachment**: Confirm policy is attached to role
4. **Test Instance Profile**: Verify profile is attached to EC2 instance

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS IAM Documentation](https://docs.aws.amazon.com/iam/)
- [AWS EC2 Documentation](https://docs.aws.amazon.com/ec2/)
- [AWS S3 Documentation](https://docs.aws.amazon.com/s3/)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [IAM Best Practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html)

---

**Note**: This is a learning exercise designed to demonstrate secure EC2-S3 integration using IAM roles. Always follow security best practices and test thoroughly in production environments.