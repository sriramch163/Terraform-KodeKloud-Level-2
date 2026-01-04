# Attach IAM Policy for DynamoDB Access Using Terraform

## 📌 Task Objective

The objective of this task is to provision a secure AWS DynamoDB setup using Terraform by creating a DynamoDB table and enforcing fine-grained, IAM-based access control. This involves creating a DynamoDB table with minimal configuration, defining an IAM role authorized to access the table, and attaching a read-only IAM policy that restricts permissions strictly to GetItem, Scan, and Query actions on the specific table.

The implementation must follow infrastructure-as-code best practices, with all core resources (DynamoDB table, IAM role, and IAM policy) defined in a single main.tf file, configurable resource names managed through variables.tf and terraform.tfvars, and key resource identifiers exposed via outputs.tf. This task ensures secure, least-privilege access to DynamoDB from trusted AWS services while maintaining a modular, auditable, and reusable Terraform configuration.

## 📁 Directory Structure

```
Attach IAM Policy for DynamoDB Access Using Terraform/
├── Task/
│   ├── task - 1.1.png           # Task requirements screenshot (part 1)
│   └── task - 1.2.png           # Task requirements screenshot (part 2)
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration
│   ├── variables.tf             # Variable definitions
│   ├── terraform.tfvars         # Variable value assignments
│   └── outputs.tf               # Output definitions
├── cmds.txt                     # Terraform commands reference
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **DynamoDB Table** (`xfusion-table`): NoSQL database table with provisioned capacity
- **IAM Role** (`xfusion-role`): Service role for EC2 instances
- **IAM Policy** (`xfusion-readonly-policy`): Read-only access policy for DynamoDB
- **Policy Attachment**: Links the policy to the role

### Security Architecture:
```
EC2 Service → Assumes → IAM Role (xfusion-role)
                           ↓ (has attached)
                       IAM Policy (xfusion-readonly-policy)
                           ↓ (grants read-only access)
                       DynamoDB Table (xfusion-table)
```

### Key Features:
- ✅ **Least Privilege**: Only read operations (GetItem, Scan, Query)
- ✅ **Resource-Specific**: Access limited to specific table ARN
- ✅ **Provisioned Capacity**: 5 RCU/WCU for predictable performance
- ✅ **Modular Configuration**: Fully configurable through variables

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with DynamoDB and IAM permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Attach IAM Policy for DynamoDB Access Using Terraform/tf-files"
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
resource "aws_dynamodb_table" "db_table" {
  name           = var.KKE_TABLE_NAME
  billing_mode   = "PROVISIONED"
  read_capacity  = 5
  write_capacity = 5
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }
}

resource "aws_iam_role" "iam_role" {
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

resource "aws_iam_policy" "read_policy" {
  name        = var.KKE_POLICY_NAME
  description = "Read-only access to the specific DynamoDB table"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "dynamodb:GetItem",
          "dynamodb:Scan",
          "dynamodb:Query"
        ]
        Effect   = "Allow"
        Resource = aws_dynamodb_table.db_table.arn
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_policy" {
  role       = aws_iam_role.iam_role.name
  policy_arn = aws_iam_policy.read_policy.arn
}
```

### variables.tf
```hcl
variable "KKE_TABLE_NAME" {
  type        = string
  description = "Name of the DynamoDB table"
}

variable "KKE_ROLE_NAME" {
  type        = string
  description = "Name of the IAM role"
}

variable "KKE_POLICY_NAME" {
  type        = string
  description = "Name of the IAM policy"
}
```

### terraform.tfvars
```hcl
KKE_TABLE_NAME  = "xfusion-table"
KKE_ROLE_NAME   = "xfusion-role"
KKE_POLICY_NAME = "xfusion-readonly-policy"
```

### outputs.tf
```hcl
output "kke_dynamodb_table" {
  value = aws_dynamodb_table.db_table.name
}

output "kke_iam_role_name" {
  value = aws_iam_role.iam_role.name
}

output "kke_iam_policy_name" {
  value = aws_iam_policy.read_policy.name
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **kke_dynamodb_table**: The name of the created DynamoDB table (`xfusion-table`)
- **kke_iam_role_name**: The name of the created IAM role (`xfusion-role`)
- **kke_iam_policy_name**: The name of the created IAM policy (`xfusion-readonly-policy`)

## 🔐 DynamoDB Access Permissions

### Granted Permissions:
- **dynamodb:GetItem**: Retrieve a single item by primary key
- **dynamodb:Scan**: Read all items in the table
- **dynamodb:Query**: Query items using partition key

### Restricted Actions:
- **Write Operations**: PutItem, UpdateItem, DeleteItem (not granted)
- **Table Management**: CreateTable, DeleteTable (not granted)
- **Other Tables**: Access limited to specific table ARN only

### Use Cases:
- **Read-Only Applications**: Applications that only need to read data
- **Reporting Services**: Generate reports from DynamoDB data
- **Monitoring Tools**: Monitor table contents without modification
- **Analytics**: Analyze data patterns without write access

## 🧪 Testing DynamoDB Access

### Create Instance Profile (if needed):
```bash
aws iam create-instance-profile --instance-profile-name xfusion-profile
aws iam add-role-to-instance-profile --instance-profile-name xfusion-profile --role-name xfusion-role
```

### Test Read Operations (from EC2 with attached role):
```bash
# Get item (should work)
aws dynamodb get-item \
  --table-name xfusion-table \
  --key '{"id":{"S":"test-id"}}'

# Scan table (should work)
aws dynamodb scan --table-name xfusion-table

# Query table (should work)
aws dynamodb query \
  --table-name xfusion-table \
  --key-condition-expression "id = :id" \
  --expression-attribute-values '{":id":{"S":"test-id"}}'
```

### Test Write Operations (should fail):
```bash
# Put item (should fail with AccessDenied)
aws dynamodb put-item \
  --table-name xfusion-table \
  --item '{"id":{"S":"test"},"data":{"S":"value"}}'
```

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy -auto-approve
```

**Note**: Ensure no applications are using the DynamoDB table before destruction.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **DynamoDB** - NoSQL Database Management
- **IAM** - Identity and Access Management
- **Security** - Cloud Security Best Practices
- **DevOps** - CI/CD Pipelines and Automation
- **Database Security** - Access Control and Compliance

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

## 🔧 DynamoDB Best Practices

### Table Design:
- **Partition Key**: Choose keys that distribute data evenly
- **Capacity Planning**: Start with provisioned, consider on-demand for variable workloads
- **Attribute Types**: Use appropriate data types (S, N, B)
- **Global Secondary Indexes**: Plan for query patterns

### Security Configuration:
- **Encryption**: Enable encryption at rest and in transit
- **VPC Endpoints**: Use VPC endpoints for private access
- **Fine-Grained Access**: Use resource-specific ARNs in policies
- **Monitoring**: Enable CloudTrail for API logging

### Cost Optimization:
- **Right-Sizing**: Monitor and adjust capacity based on usage
- **Auto Scaling**: Enable auto scaling for variable workloads
- **Reserved Capacity**: Consider reserved capacity for predictable workloads
- **Data Lifecycle**: Implement TTL for temporary data

## 🔧 Advanced IAM Configurations

### Condition-Based Access:
```hcl
resource "aws_iam_policy" "conditional_policy" {
  name = "conditional-dynamodb-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "dynamodb:GetItem",
          "dynamodb:Query"
        ]
        Effect   = "Allow"
        Resource = aws_dynamodb_table.db_table.arn
        Condition = {
          StringEquals = {
            "dynamodb:LeadingKeys" = ["${aws:username}"]
          }
        }
      },
    ]
  })
}
```

### Cross-Account Access:
```hcl
resource "aws_iam_role" "cross_account_role" {
  name = "cross-account-dynamodb-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::ACCOUNT-ID:root"
        }
        Condition = {
          StringEquals = {
            "sts:ExternalId" = "unique-external-id"
          }
        }
      },
    ]
  })
}
```

## 🔧 Troubleshooting

### Common Issues:
- **Table Already Exists**: DynamoDB table names must be unique within region
- **Insufficient Permissions**: Ensure Terraform has DynamoDB and IAM permissions
- **Capacity Errors**: Verify read/write capacity settings
- **Policy Syntax**: Validate JSON policy documents

### Validation Commands:
```bash
# List DynamoDB tables
aws dynamodb list-tables

# Describe table
aws dynamodb describe-table --table-name xfusion-table

# List IAM roles
aws iam list-roles --query 'Roles[?RoleName==`xfusion-role`]'

# Get attached policies
aws iam list-attached-role-policies --role-name xfusion-role
```

### Debug Steps:
1. **Verify Table Creation**: Check table status in AWS Console
2. **Check IAM Resources**: Confirm role and policy creation
3. **Test Policy Attachment**: Verify policy is attached to role
4. **Validate Permissions**: Test read operations with assumed role

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS DynamoDB Documentation](https://docs.aws.amazon.com/dynamodb/)
- [AWS IAM Documentation](https://docs.aws.amazon.com/iam/)
- [DynamoDB Security](https://docs.aws.amazon.com/dynamodb/latest/developerguide/security.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [DynamoDB Best Practices](https://docs.aws.amazon.com/dynamodb/latest/developerguide/best-practices.html)

---

**Note**: This is a learning exercise designed to demonstrate secure DynamoDB access control using Terraform and IAM. Always follow security best practices and test thoroughly in production environments.