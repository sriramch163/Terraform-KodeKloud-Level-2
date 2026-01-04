# Attach IAM Role with Inline Policy Using Terraform

## 📌 Task Objective

The objective of this task is to implement IAM-based access control for AWS resources using Terraform by creating an IAM Role and an IAM Policy, and attaching the policy to the role. The IAM policy must grant permissions to list EC2 instances, enabling controlled read-only access for internal DevOps use cases. The solution must be structured using Terraform best practices, with resource definitions consolidated in a single main.tf file, configurable role and policy names managed through variables.tf and terraform.tfvars, and key outputs exposed via outputs.tf for validation and reuse. This ensures a modular, configurable, and auditable IAM setup aligned with infrastructure-as-code principles.

## 📁 Directory Structure

```
Attach IAM Role with Inline Policy Using Terraform/
├── Task/
│   └── task.png                 # Task requirements screenshot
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
- **IAM Role** (`devops-role`): Service role for EC2 instances
- **IAM Policy** (`devops-policy`): Read-only EC2 permissions policy
- **Policy Attachment**: Links the policy to the role

### IAM Architecture:
```
EC2 Service → Assumes → IAM Role (devops-role)
                           ↓ (has attached)
                       IAM Policy (devops-policy)
                           ↓ (grants)
                       ec2:DescribeInstances
```

### Key Features:
- ✅ **Least Privilege**: Only grants EC2 describe permissions
- ✅ **Modular Design**: Configurable through variables
- ✅ **Service Role**: Designed for EC2 service assumption
- ✅ **Read-Only Access**: Safe for DevOps monitoring tasks

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with IAM permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Attach IAM Role with Inline Policy Using Terraform/tf-files"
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
resource "aws_iam_role" "role" {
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

resource "aws_iam_policy" "policy" {
  name        = var.KKE_POLICY_NAME
  description = "Policy to list EC2 instances"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["ec2:DescribeInstances"]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.role.name
  policy_arn = aws_iam_policy.policy.arn
}
```

### variables.tf
```hcl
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
KKE_ROLE_NAME   = "devops-role"
KKE_POLICY_NAME = "devops-policy"
```

### outputs.tf
```hcl
output "kke_iam_role_name" {
  value = aws_iam_role.role.name
}

output "kke_iam_policy_name" {
  value = aws_iam_policy.policy.name
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **kke_iam_role_name**: The name of the created IAM role (`devops-role`)
- **kke_iam_policy_name**: The name of the created IAM policy (`devops-policy`)

## 🔐 IAM Policy Permissions

### Granted Permissions:
- **ec2:DescribeInstances**: List and view EC2 instance details

### Use Cases:
- **Monitoring**: DevOps teams can list instances for monitoring
- **Inventory**: Automated scripts can catalog EC2 resources
- **Compliance**: Auditing tools can verify instance configurations
- **Cost Management**: Tools can analyze instance usage patterns

### Security Benefits:
- **Read-Only Access**: Cannot modify or terminate instances
- **Scoped Permissions**: Limited to EC2 describe operations only
- **Service Role**: No direct user access, only service assumption
- **Auditable**: All actions logged via CloudTrail

## 🧪 Testing IAM Role

### Create Instance Profile (if needed):
```bash
aws iam create-instance-profile --instance-profile-name devops-profile
aws iam add-role-to-instance-profile --instance-profile-name devops-profile --role-name devops-role
```

### Test Permissions:
```bash
# Assume role and test (from EC2 instance with attached role)
aws ec2 describe-instances --region us-east-1

# Should return list of EC2 instances
# Any other EC2 operations should fail (e.g., terminate-instances)
```

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Note**: Ensure no EC2 instances are using this role before destruction.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **IAM** - Identity and Access Management
- **Security** - Cloud Security Best Practices
- **DevOps** - CI/CD Pipelines and Automation
- **Access Control** - Role-Based Access Control (RBAC)
- **Compliance** - Security and Governance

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

### Role Design:
- **Principle of Least Privilege**: Grant minimum required permissions
- **Service-Specific**: Create roles for specific AWS services
- **Descriptive Naming**: Use clear, consistent naming conventions
- **Regular Audits**: Review and update permissions regularly

### Policy Management:
- **Granular Permissions**: Specify exact actions needed
- **Resource Scoping**: Limit access to specific resources when possible
- **Version Control**: Track policy changes in infrastructure code
- **Testing**: Validate permissions in non-production environments

### Security Considerations:
- **Trust Policies**: Carefully define who can assume roles
- **External ID**: Use for cross-account access scenarios
- **MFA Requirements**: Consider MFA for sensitive operations
- **Session Duration**: Set appropriate session timeouts

## 🔧 Advanced IAM Configurations

### Role with Conditions:
```hcl
resource "aws_iam_role" "conditional_role" {
  name = "conditional-devops-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Condition = {
          StringEquals = {
            "aws:RequestedRegion" = "us-east-1"
          }
        }
      },
    ]
  })
}
```

### Policy with Resource Restrictions:
```hcl
resource "aws_iam_policy" "restricted_policy" {
  name = "restricted-ec2-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = ["ec2:DescribeInstances"]
        Effect = "Allow"
        Resource = "*"
        Condition = {
          StringEquals = {
            "ec2:Region" = "us-east-1"
          }
        }
      },
    ]
  })
}
```

## 🔧 Troubleshooting

### Common Issues:
- **Role Already Exists**: IAM role names must be unique within account
- **Policy Syntax Errors**: Validate JSON policy documents
- **Permission Denied**: Ensure Terraform has IAM permissions
- **Attachment Failures**: Verify role and policy exist before attachment

### Validation Commands:
```bash
# List IAM roles
aws iam list-roles --query 'Roles[?RoleName==`devops-role`]'

# Get role details
aws iam get-role --role-name devops-role

# List attached policies
aws iam list-attached-role-policies --role-name devops-role

# Get policy document
aws iam get-policy --policy-arn <policy-arn>
```

### Debug Steps:
1. **Verify Role Creation**: Check if role exists in AWS Console
2. **Check Policy Syntax**: Validate JSON policy document
3. **Test Attachment**: Confirm policy is attached to role
4. **Validate Permissions**: Test role assumption and permissions

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS IAM Documentation](https://docs.aws.amazon.com/iam/)
- [IAM Best Practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html)
- [IAM Policy Language](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_grammar.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS Security Best Practices](https://docs.aws.amazon.com/wellarchitected/latest/security-pillar/welcome.html)

---

**Note**: This is a learning exercise designed to demonstrate IAM role and policy management using Terraform. Always follow security best practices and test thoroughly in production environments.