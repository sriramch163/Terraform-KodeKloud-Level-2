# Access Secrets Manager with IAM Role Using Terraform

## 📌 Task Objective

The objective of this task is to securely manage and retrieve application secrets using AWS Secrets Manager by implementing IAM-based access control through Terraform. The task focuses on enabling EC2 instances to access sensitive information in a secure, least-privilege manner. Specifically, the objective is to:

- **Create a secret** in AWS Secrets Manager to store sensitive application credentials
- **Configure an IAM role** that can be assumed by EC2 instances
- **Define and attach an inline IAM policy** that grants permission to retrieve the secret from AWS Secrets Manager
- **Parameterize key resource names** and secret values using Terraform variables to improve reusability and maintainability
- **Expose the names** of the created secret, IAM role, and IAM policy through Terraform outputs
- **Ensure all resources** are provisioned using the existing main.tf, along with variables.tf and outputs.tf, and validate the configuration with a clean terraform plan showing no pending changes

This setup ensures secure secret retrieval for EC2-based applications while following Infrastructure as Code and AWS security best practices.

## 📁 Directory Structure

```
Access Secrets Manager with IAM Role Using Terraform/
├── Task/
│   ├── task - 1.1.png           # Task requirements screenshot (part 1)
│   └── task - 1.2.png           # Task requirements screenshot (part 2)
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration
│   ├── variables.tf             # Variable definitions with defaults
│   └── outputs.tf               # Output definitions
├── cmds.txt                     # Terraform commands reference
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **Secrets Manager Secret** (`devops-app-secret`): Stores sensitive application credentials
- **Secret Version**: Contains the actual secret value (database credentials)
- **IAM Role** (`devops-app-role`): Service role for EC2 instances
- **Inline IAM Policy** (`devops-app-policy`): Grants secret retrieval permissions

### Security Architecture:
```
EC2 Instance → Assumes → IAM Role (devops-app-role)
                            ↓ (has inline policy)
                        IAM Policy (devops-app-policy)
                            ↓ (grants secretsmanager:GetSecretValue)
                        Secrets Manager Secret (devops-app-secret)
                            ↓ (contains)
                        Database Credentials (JSON)
```

### Key Features:
- ✅ **Secure Secret Storage**: Encrypted storage in AWS Secrets Manager
- ✅ **Least Privilege**: Only grants secret retrieval permissions
- ✅ **Resource-Specific**: Access limited to specific secret ARN
- ✅ **Inline Policy**: Policy directly attached to role for tight coupling
- ✅ **Parameterized**: Fully configurable through variables

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with Secrets Manager and IAM permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Access Secrets Manager with IAM Role Using Terraform/tf-files"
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

### variables.tf
```hcl
variable "KKE_SECRET_NAME" {
  description = "Name for the Secrets Manager secret"
  default     = "devops-app-secret"
}

variable "KKE_SECRET_VALUE" {
  description = "Value for the secret"
  default     = "{\"db_user\":\"admin\",\"db_pass\":\"supersecret\"}"
}

variable "KKE_ROLE_NAME" {
  description = "Name for the IAM role"
  default     = "devops-app-role"
}

variable "KKE_POLICY_NAME" {
  description = "Name for the IAM policy"
  default     = "devops-app-policy"
}
```

### main.tf
```hcl
resource "aws_secretsmanager_secret" "app_secret" {
  name = var.KKE_SECRET_NAME
}

resource "aws_secretsmanager_secret_version" "app_secret_val" {
  secret_id     = aws_secretsmanager_secret.app_secret.id
  secret_string = var.KKE_SECRET_VALUE
}

resource "aws_iam_role" "app_role" {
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

resource "aws_iam_role_policy" "app_policy" {
  name = var.KKE_POLICY_NAME
  role = aws_iam_role.app_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "secretsmanager:GetSecretValue"
        Effect   = "Allow"
        Resource = aws_secretsmanager_secret.app_secret.arn
      },
    ]
  })
}
```

### outputs.tf
```hcl
output "KKE_secret_name" {
  description = "The secret name"
  value       = aws_secretsmanager_secret.app_secret.name
}

output "KKE_role_name" {
  description = "The IAM role name"
  value       = aws_iam_role.app_role.name
}

output "KKE_policy_name" {
  description = "The IAM policy name"
  value       = aws_iam_role_policy.app_policy.name
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **KKE_secret_name**: The name of the created secret (`devops-app-secret`)
- **KKE_role_name**: The name of the created IAM role (`devops-app-role`)
- **KKE_policy_name**: The name of the created inline IAM policy (`devops-app-policy`)

## 🔐 Secret Content

### Default Secret Value:
```json
{
  "db_user": "admin",
  "db_pass": "supersecret"
}
```

### Secret Structure:
- **Format**: JSON string containing key-value pairs
- **Use Case**: Database connection credentials
- **Encryption**: Automatically encrypted at rest by AWS
- **Versioning**: Supports multiple versions for rotation

## 🧪 Testing Secret Access

### Create Instance Profile (if needed):
```bash
aws iam create-instance-profile --instance-profile-name devops-app-profile
aws iam add-role-to-instance-profile --instance-profile-name devops-app-profile --role-name devops-app-role
```

### Test Secret Retrieval (from EC2 with attached role):
```bash
# Get secret value (should work)
aws secretsmanager get-secret-value --secret-id devops-app-secret

# Parse JSON secret value
SECRET_VALUE=$(aws secretsmanager get-secret-value --secret-id devops-app-secret --query SecretString --output text)
echo $SECRET_VALUE | jq .

# Extract specific values
DB_USER=$(echo $SECRET_VALUE | jq -r .db_user)
DB_PASS=$(echo $SECRET_VALUE | jq -r .db_pass)
```

### Test Restricted Actions (should fail):
```bash
# Try to update secret (should fail with AccessDenied)
aws secretsmanager update-secret --secret-id devops-app-secret --description "Updated description"

# Try to delete secret (should fail with AccessDenied)
aws secretsmanager delete-secret --secret-id devops-app-secret
```

## 🔒 IAM Policy Permissions

### Granted Permissions:
- **secretsmanager:GetSecretValue**: Retrieve secret value from specific secret

### Restricted Actions:
- **Secret Management**: CreateSecret, DeleteSecret, UpdateSecret
- **Version Management**: PutSecretValue, UpdateSecretVersionStage
- **Other Secrets**: Access limited to specific secret ARN only

### Use Cases:
- **Application Configuration**: Retrieve database connection strings
- **API Keys**: Access third-party service credentials
- **Certificates**: Retrieve SSL/TLS certificates
- **Environment Variables**: Secure configuration for applications

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Note**: Secrets Manager has a recovery window (7-30 days) for deleted secrets. Use `--force-delete-without-recovery` flag if immediate deletion is needed.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **Secrets Manager** - Secure Secret Storage and Retrieval
- **IAM** - Identity and Access Management
- **Security** - Cloud Security Best Practices
- **DevOps** - CI/CD Pipelines and Automation
- **Application Security** - Secure Configuration Management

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

## 🔧 Secrets Manager Best Practices

### Secret Design:
- **JSON Format**: Use structured JSON for complex secrets
- **Descriptive Names**: Use clear, consistent naming conventions
- **Least Privilege**: Grant minimal required permissions
- **Resource-Specific**: Use specific secret ARNs in policies

### Security Configuration:
- **Encryption**: Secrets are encrypted at rest by default
- **Rotation**: Implement automatic secret rotation
- **Cross-Region**: Consider cross-region replication for DR
- **Monitoring**: Enable CloudTrail for secret access logging

### Cost Optimization:
- **Secret Consolidation**: Group related secrets when appropriate
- **Lifecycle Management**: Delete unused secrets
- **Regional Placement**: Store secrets in appropriate regions
- **Version Management**: Clean up old secret versions

## 🔧 Advanced Configurations

### Secret with Automatic Rotation:
```hcl
resource "aws_secretsmanager_secret" "db_secret" {
  name                    = "database-credentials"
  description             = "Database credentials with rotation"
  recovery_window_in_days = 7

  rotation_rules {
    automatically_after_days = 30
  }
}
```

### Cross-Region Secret Replication:
```hcl
resource "aws_secretsmanager_secret" "replicated_secret" {
  name = "replicated-secret"

  replica {
    region = "us-west-2"
  }

  replica {
    region = "eu-west-1"
  }
}
```

### Conditional IAM Policy:
```hcl
resource "aws_iam_role_policy" "conditional_policy" {
  name = "conditional-secrets-policy"
  role = aws_iam_role.app_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "secretsmanager:GetSecretValue"
        Effect   = "Allow"
        Resource = aws_secretsmanager_secret.app_secret.arn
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
- **Secret Already Exists**: Secret names must be unique within region
- **Permission Denied**: Ensure IAM permissions for Secrets Manager operations
- **JSON Format Errors**: Validate JSON structure in secret values
- **Recovery Window**: Deleted secrets have recovery period

### Validation Commands:
```bash
# List secrets
aws secretsmanager list-secrets

# Describe secret
aws secretsmanager describe-secret --secret-id devops-app-secret

# List IAM roles
aws iam list-roles --query 'Roles[?RoleName==`devops-app-role`]'

# Get inline policies
aws iam list-role-policies --role-name devops-app-role
```

### Debug Steps:
1. **Verify Secret Creation**: Check secret exists in AWS Console
2. **Test IAM Permissions**: Assume role and test secret retrieval
3. **Check Policy Attachment**: Verify inline policy is attached to role
4. **Validate JSON**: Ensure secret value is valid JSON

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS Secrets Manager Documentation](https://docs.aws.amazon.com/secretsmanager/)
- [AWS IAM Documentation](https://docs.aws.amazon.com/iam/)
- [Secrets Manager Best Practices](https://docs.aws.amazon.com/secretsmanager/latest/userguide/best-practices.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Security Best Practices](https://docs.aws.amazon.com/wellarchitected/latest/security-pillar/welcome.html)

---

**Note**: This is a learning exercise designed to demonstrate secure secret management using Terraform and AWS Secrets Manager. Always follow security best practices and avoid hardcoding sensitive values in production environments.