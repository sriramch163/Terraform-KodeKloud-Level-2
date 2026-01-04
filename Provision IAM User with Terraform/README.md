# Provision IAM User with Terraform

## 📌 Task Objective

The objective of this task is to demonstrate the use of Terraform provisioners by creating an AWS IAM user and leveraging the local-exec provisioner to perform a post-provisioning action. Specifically, the task involves creating an IAM user using Terraform and configuring a local-exec provisioner to log a confirmation message to a local file upon successful user creation. The implementation must follow infrastructure-as-code best practices, with the IAM user resource defined in a single main.tf file, configurable user input managed through variables.tf and terraform.tfvars, and the created IAM user name exposed via outputs.tf for validation. This task helps in understanding how Terraform can integrate infrastructure provisioning with local system actions.

## 📁 Directory Structure

```
Provision IAM User with Terraform/
├── Task/
│   └── task.png                 # Task requirements screenshot
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration with provisioner
│   ├── variables.tf             # Variable definitions
│   ├── terraform.tfvars         # Variable value assignments
│   └── outputs.tf               # Output definitions
├── cmds.txt                     # Terraform commands reference
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **IAM User** (`iamuser_kirsty`): AWS IAM user for access management

### Terraform Provisioner:
- **local-exec**: Executes local command after user creation
- **Log File**: Creates confirmation log at `/home/bob/terraform/KKE_user_created.log`

### Workflow:
```
1. Terraform creates IAM User
2. local-exec provisioner triggers
3. Confirmation message logged locally
4. Output displays user name
```

### Key Features:
- ✅ **Infrastructure Provisioning**: Creates AWS IAM user
- ✅ **Post-Provisioning Actions**: Executes local commands
- ✅ **Logging Integration**: Records creation events locally
- ✅ **Modular Configuration**: Uses variables for flexibility

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with IAM permissions
- Write access to `/home/bob/terraform/` directory

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Provision IAM User with Terraform/tf-files"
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

5. **Verify outputs and log file**
   ```bash
   terraform output
   cat /home/bob/terraform/KKE_user_created.log
   ```

## 📋 Configuration Details

### main.tf
```hcl
resource "aws_iam_user" "user" {
  name = var.KKE_USER_NAME

  provisioner "local-exec" {
    command = "echo 'KKE ${self.name} has been created successfully!' >> /home/bob/terraform/KKE_user_created.log"
  }
}
```

### variables.tf
```hcl
variable "KKE_USER_NAME" {
  type        = string
  description = "Name of the IAM user"
}
```

### terraform.tfvars
```hcl
KKE_USER_NAME = "iamuser_kirsty"
```

### outputs.tf
```hcl
output "kke_iam_user_name" {
  value = aws_iam_user.user.name
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **kke_iam_user_name**: The name of the created IAM user (`iamuser_kirsty`)
- **Log File**: Confirmation message in `/home/bob/terraform/KKE_user_created.log`

### Log File Content:
```
KKE iamuser_kirsty has been created successfully!
```

## 🔧 Terraform Provisioners

### local-exec Provisioner:
- **Purpose**: Execute commands on the local machine
- **Timing**: Runs after resource creation
- **Use Cases**: Logging, notifications, local file operations
- **Context**: Has access to resource attributes via `self`

### Provisioner Features:
- **Self Reference**: `${self.name}` accesses the created user's name
- **Command Execution**: Runs shell commands locally
- **Error Handling**: Provisioner failures can fail the entire resource
- **Idempotency**: Provisioners run only during resource creation

### Alternative Provisioners:
- **remote-exec**: Execute commands on remote machines
- **file**: Copy files to remote machines
- **null_resource**: Trigger provisioners without creating resources

## 🧪 Testing and Validation

### Verify IAM User Creation:
```bash
# List IAM users
aws iam list-users --query 'Users[?UserName==`iamuser_kirsty`]'

# Get user details
aws iam get-user --user-name iamuser_kirsty
```

### Check Log File:
```bash
# View log file content
cat /home/bob/terraform/KKE_user_created.log

# Check file permissions
ls -la /home/bob/terraform/KKE_user_created.log
```

### Validate Outputs:
```bash
# Display Terraform outputs
terraform output

# Get specific output
terraform output kke_iam_user_name
```

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy -auto-approve
```

**Note**: The log file will remain after resource destruction. Clean up manually if needed:
```bash
rm /home/bob/terraform/KKE_user_created.log
```

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **IAM** - Identity and Access Management
- **Provisioners** - Post-deployment automation
- **DevOps** - CI/CD Pipelines and Automation
- **Infrastructure Automation** - Automated provisioning and configuration
- **Logging and Monitoring** - System observability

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

## 🔧 Provisioner Best Practices

### When to Use Provisioners:
- **Bootstrap Configuration**: Initial setup after resource creation
- **Integration Tasks**: Connect with external systems
- **Logging and Notifications**: Record provisioning events
- **Custom Actions**: Tasks not supported by providers

### When to Avoid Provisioners:
- **Configuration Management**: Use dedicated tools like Ansible
- **Application Deployment**: Use CI/CD pipelines instead
- **Complex Logic**: Consider external scripts or tools
- **State Management**: Provisioners don't track state changes

### Security Considerations:
- **Command Injection**: Sanitize variables used in commands
- **Credential Exposure**: Avoid hardcoding sensitive data
- **Local Permissions**: Ensure appropriate file system access
- **Error Handling**: Plan for provisioner failures

## 🔧 Advanced Provisioner Configurations

### Conditional Provisioner:
```hcl
resource "aws_iam_user" "user" {
  name = var.KKE_USER_NAME

  provisioner "local-exec" {
    command = "echo 'User ${self.name} created' >> ${var.log_file}"
    when    = create
  }

  provisioner "local-exec" {
    command = "echo 'User ${self.name} destroyed' >> ${var.log_file}"
    when    = destroy
  }
}
```

### Provisioner with Error Handling:
```hcl
resource "aws_iam_user" "user" {
  name = var.KKE_USER_NAME

  provisioner "local-exec" {
    command     = "echo 'User created' >> /tmp/log.txt"
    on_failure  = continue
    working_dir = "/tmp"
  }
}
```

### Using null_resource for Provisioners:
```hcl
resource "null_resource" "log_creation" {
  depends_on = [aws_iam_user.user]

  provisioner "local-exec" {
    command = "echo 'IAM user ${aws_iam_user.user.name} provisioned at $(date)' >> /tmp/audit.log"
  }

  triggers = {
    user_name = aws_iam_user.user.name
  }
}
```

## 🔧 Troubleshooting

### Common Issues:
- **Permission Denied**: Check file system permissions for log directory
- **Command Not Found**: Ensure required commands are available in PATH
- **Provisioner Failures**: Check command syntax and dependencies
- **Log File Issues**: Verify directory exists and is writable

### Debug Commands:
```bash
# Check directory permissions
ls -la /home/bob/terraform/

# Create directory if missing
mkdir -p /home/bob/terraform/

# Test command manually
echo 'Test message' >> /home/bob/terraform/test.log

# View Terraform logs
export TF_LOG=DEBUG
terraform apply
```

### Validation Steps:
1. **Verify AWS Credentials**: Ensure IAM permissions for user creation
2. **Check File Paths**: Confirm log directory exists and is writable
3. **Test Commands**: Run provisioner commands manually
4. **Review Logs**: Check Terraform debug logs for errors

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [Terraform Provisioners](https://www.terraform.io/docs/language/resources/provisioners/syntax.html)
- [AWS IAM Documentation](https://docs.aws.amazon.com/iam/)
- [local-exec Provisioner](https://www.terraform.io/docs/language/resources/provisioners/local-exec.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Best Practices](https://www.terraform.io/docs/cloud/guides/recommended-practices/index.html)

---

**Note**: This is a learning exercise designed to demonstrate Terraform provisioners and IAM user management. Always follow security best practices and test thoroughly in production environments.