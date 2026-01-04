# Create DynamoDB Table Using CloudFormation Using Terraform

## 📌 Task Objective

The objective of this task is to automate AWS infrastructure provisioning using Terraform by creating and managing an AWS CloudFormation stack that deploys a DynamoDB table. This involves defining a CloudFormation stack with a specified name, ensuring the stack provisions a DynamoDB table as part of its template, and managing the stack lifecycle through Terraform. The configuration must leverage predefined local variables for the CloudFormation template, accept the DynamoDB table name via Terraform variables, and include lifecycle rules to ignore parameter changes. The stack name must be exposed using Terraform outputs, ensuring the configuration follows Infrastructure as Code best practices and results in a clean terraform plan with no pending changes.

## 📁 Directory Structure

```
Create DynamoDB Table Using CloudFormation Using Terraform/
├── Task/
│   └── task.png                 # Task requirements screenshot
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration with locals
│   ├── variables.tf             # Variable definitions
│   └── outputs.tf               # Output definitions
├── cmds.txt                     # Terraform commands reference
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **CloudFormation Stack** (`devops-dynamodb-stack`): Manages DynamoDB table lifecycle
- **DynamoDB Table** (`devops-cf-dynamodb-table`): NoSQL database table created via CloudFormation

### Architecture Flow:
```
Terraform Configuration
    ↓ (creates and manages)
CloudFormation Stack (devops-dynamodb-stack)
    ↓ (provisions via template)
DynamoDB Table (devops-cf-dynamodb-table)
    ↓ (with configuration)
- Pay-per-request billing
- String partition key (id)
- Managed by CloudFormation
```

### Key Features:
- ✅ **Hybrid IaC Approach**: Terraform managing CloudFormation stacks
- ✅ **Template-Based Deployment**: CloudFormation template defined in Terraform locals
- ✅ **Lifecycle Management**: Ignores parameter changes to prevent drift
- ✅ **Variable-Driven**: Configurable table name through Terraform variables

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with CloudFormation and DynamoDB permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Create DynamoDB Table Using CloudFormation Using Terraform/tf-files"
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
locals {
  cf_template_body = jsonencode({
    AWSTemplateFormatVersion = "2010-09-09"
    Description = "DynamoDB table created via CloudFormation"
    Resources = {
      DynamoDBTable = {
        Type = "AWS::DynamoDB::Table"
        Properties = {
          TableName = var.KKE_DYNAMODB_TABLE_NAME
          BillingMode = "PAY_PER_REQUEST"
          AttributeDefinitions = [
            {
              AttributeName = "id"
              AttributeType = "S"
            }
          ]
          KeySchema = [
            {
              AttributeName = "id"
              KeyType = "HASH"
            }
          ]
        }
      }
    }
  })
}

resource "aws_cloudformation_stack" "dynamodb_stack" {
  name = "devops-dynamodb-stack"

  template_body = local.cf_template_body

  lifecycle {
    ignore_changes = [parameters]
  }
}
```

### variables.tf
```hcl
variable "KKE_DYNAMODB_TABLE_NAME" {
  description = "Dynamodb table name"
  type        = string
  default     = "devops-cf-dynamodb-table"
}
```

### outputs.tf
```hcl
output "KKE_stack_name" {
  value = aws_cloudformation_stack.dynamodb_stack.name
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **KKE_stack_name**: The name of the CloudFormation stack (`devops-dynamodb-stack`)

## 🔄 CloudFormation Template Details

### Template Structure:
- **Format Version**: 2010-09-09 (latest CloudFormation template format)
- **Description**: Descriptive text explaining the template purpose
- **Resources**: Single DynamoDB table resource definition

### DynamoDB Table Configuration:
- **Table Name**: Configurable via Terraform variable
- **Billing Mode**: Pay-per-request (on-demand pricing)
- **Partition Key**: `id` (String type)
- **Key Schema**: Hash key only (simple primary key)

### CloudFormation Benefits:
- **Native AWS Integration**: Deep integration with AWS services
- **Rollback Capabilities**: Automatic rollback on deployment failures
- **Stack Management**: Grouped resource lifecycle management
- **Change Detection**: Built-in drift detection and remediation

## 🧪 Testing and Validation

### Verify CloudFormation Stack:
```bash
# List CloudFormation stacks
aws cloudformation list-stacks --stack-status-filter CREATE_COMPLETE

# Describe the specific stack
aws cloudformation describe-stacks --stack-name devops-dynamodb-stack

# Get stack resources
aws cloudformation describe-stack-resources --stack-name devops-dynamodb-stack
```

### Verify DynamoDB Table:
```bash
# List DynamoDB tables
aws dynamodb list-tables

# Describe the table
aws dynamodb describe-table --table-name devops-cf-dynamodb-table

# Test table operations
aws dynamodb put-item \
  --table-name devops-cf-dynamodb-table \
  --item '{"id":{"S":"test-id"},"data":{"S":"test-data"}}'

aws dynamodb get-item \
  --table-name devops-cf-dynamodb-table \
  --key '{"id":{"S":"test-id"}}'
```

### Verify Terraform State:
```bash
# Show Terraform state
terraform show

# List Terraform resources
terraform state list

# Get specific resource details
terraform state show aws_cloudformation_stack.dynamodb_stack
```

## 🔧 Lifecycle Management

### Ignore Changes Configuration:
```hcl
lifecycle {
  ignore_changes = [parameters]
}
```

### Purpose:
- **Prevents Drift**: Ignores changes to CloudFormation parameters
- **Stability**: Maintains consistent stack state
- **Flexibility**: Allows manual parameter updates without Terraform interference

### Alternative Lifecycle Rules:
```hcl
lifecycle {
  # Prevent accidental deletion
  prevent_destroy = true
  
  # Ignore specific attributes
  ignore_changes = [parameters, tags]
  
  # Create before destroy
  create_before_destroy = true
}
```

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Note**: This will delete both the CloudFormation stack and the DynamoDB table it created.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **CloudFormation** - AWS Native Infrastructure as Code
- **DynamoDB** - NoSQL Database Management
- **Hybrid IaC** - Combining multiple IaC tools
- **DevOps** - CI/CD Pipelines and Automation
- **Stack Management** - Resource Lifecycle Management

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

## 🔧 Hybrid IaC Best Practices

### When to Use Terraform + CloudFormation:
- **Legacy Systems**: Existing CloudFormation templates
- **AWS-Specific Features**: CloudFormation-only resources
- **Team Expertise**: Teams familiar with CloudFormation
- **Compliance Requirements**: CloudFormation-mandated deployments

### Template Management:
- **Version Control**: Store templates in version control
- **Parameterization**: Use variables for flexibility
- **Validation**: Validate templates before deployment
- **Documentation**: Document template purpose and usage

### State Management:
- **Terraform State**: Manages CloudFormation stack lifecycle
- **CloudFormation State**: Manages individual resources within stack
- **Drift Detection**: Monitor both Terraform and CloudFormation drift
- **Backup Strategy**: Backup both state files and templates

## 🔧 Advanced Configurations

### Parameterized CloudFormation Template:
```hcl
locals {
  cf_template_body = jsonencode({
    AWSTemplateFormatVersion = "2010-09-09"
    Parameters = {
      TableName = {
        Type = "String"
        Default = var.KKE_DYNAMODB_TABLE_NAME
      }
      BillingMode = {
        Type = "String"
        Default = "PAY_PER_REQUEST"
        AllowedValues = ["PAY_PER_REQUEST", "PROVISIONED"]
      }
    }
    Resources = {
      DynamoDBTable = {
        Type = "AWS::DynamoDB::Table"
        Properties = {
          TableName = { Ref = "TableName" }
          BillingMode = { Ref = "BillingMode" }
          # ... other properties
        }
      }
    }
  })
}

resource "aws_cloudformation_stack" "dynamodb_stack" {
  name = "devops-dynamodb-stack"
  template_body = local.cf_template_body
  
  parameters = {
    TableName = var.KKE_DYNAMODB_TABLE_NAME
    BillingMode = "PAY_PER_REQUEST"
  }
}
```

### Stack with Outputs:
```hcl
locals {
  cf_template_body = jsonencode({
    # ... template content ...
    Outputs = {
      TableName = {
        Description = "Name of the DynamoDB table"
        Value = { Ref = "DynamoDBTable" }
        Export = {
          Name = "DynamoDBTableName"
        }
      }
      TableArn = {
        Description = "ARN of the DynamoDB table"
        Value = { "Fn::GetAtt" = ["DynamoDBTable", "Arn"] }
      }
    }
  })
}
```

## 🔧 Troubleshooting

### Common Issues:
- **Stack Creation Failed**: Check CloudFormation events for detailed errors
- **Template Validation Errors**: Validate JSON syntax and CloudFormation schema
- **Permission Denied**: Ensure IAM permissions for CloudFormation and DynamoDB
- **Resource Conflicts**: Check for existing resources with same names

### Validation Commands:
```bash
# Validate CloudFormation template
aws cloudformation validate-template --template-body file://template.json

# Check stack events
aws cloudformation describe-stack-events --stack-name devops-dynamodb-stack

# Get stack status
aws cloudformation describe-stacks --stack-name devops-dynamodb-stack --query 'Stacks[0].StackStatus'
```

### Debug Steps:
1. **Verify Template**: Validate CloudFormation template syntax
2. **Check Permissions**: Ensure adequate IAM permissions
3. **Review Events**: Check CloudFormation stack events for errors
4. **Test Resources**: Verify DynamoDB table creation and accessibility
5. **State Consistency**: Compare Terraform state with actual resources

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS CloudFormation Documentation](https://docs.aws.amazon.com/cloudformation/)
- [AWS DynamoDB Documentation](https://docs.aws.amazon.com/dynamodb/)
- [CloudFormation Template Reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/template-reference.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Hybrid IaC Patterns](https://docs.aws.amazon.com/whitepapers/latest/introduction-devops-aws/infrastructure-as-code.html)

---

**Note**: This is a learning exercise designed to demonstrate hybrid Infrastructure as Code using Terraform and CloudFormation. Always follow best practices and test thoroughly in production environments.