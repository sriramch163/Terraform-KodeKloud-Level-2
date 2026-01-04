# Prevent S3 Bucket Deletion via Terraform

## 📌 Project Objective

**Objective**: To provision a secure, persistent AWS S3 bucket using Terraform Infrastructure as Code (IaC). The configuration creates a dynamically named bucket (nautilus-s3-28332) and enforces a strict prevent_destroy lifecycle rule to mitigate the risk of accidental data loss or infrastructure deletion. The project adheres to modular best practices by separating variable definitions, variable assignments, resource logic, and output values.

## 📁 Directory Structure

```
Prevent S3 Bucket Deletion via Terraform/
├── Task/
│   └── task.png                 # Task requirements screenshot
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration with lifecycle rules
│   ├── variables.tf             # Variable definitions
│   ├── terraform.tfvars         # Variable value assignments
│   └── outputs.tf               # Output definitions
├── cmds.txt                     # Terraform commands reference
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **S3 Bucket** (`secure_bucket`): Protected bucket with deletion prevention

### Key Security Features:
- ✅ **Lifecycle Protection**: `prevent_destroy = true` prevents accidental deletion
- ✅ **Modular Design**: Separated configuration files for maintainability
- ✅ **Dynamic Naming**: Configurable bucket name via variables
- ✅ **Infrastructure as Code**: Version-controlled and repeatable deployment

### Terraform Best Practices Implemented:
- **Variable Separation**: Definitions in `variables.tf`
- **Value Assignment**: Configuration in `terraform.tfvars`
- **Resource Logic**: Main configuration in `main.tf`
- **Output Management**: Results in `outputs.tf`

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with S3 permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Prevent S3 Bucket Deletion via Terraform/tf-files"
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
resource "aws_s3_bucket" "secure_bucket" {
  bucket = var.KKE_BUCKET_NAME

  # Lifecycle rule to prevent accidental deletion
  lifecycle {
    prevent_destroy = true
  }
}
```

### variables.tf
```hcl
variable "KKE_BUCKET_NAME" {
  description = "The name of the S3 bucket to be created"
  type        = string
}
```

### terraform.tfvars
```hcl
KKE_BUCKET_NAME = "nautilus-s3-28332"
```

### outputs.tf
```hcl
output "s3_bucket_name" {
  description = "Name of the created bucket"
  value       = aws_s3_bucket.secure_bucket.id
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **s3_bucket_name**: The name of the created S3 bucket (`nautilus-s3-28332`)

## 🛡️ Deletion Prevention

### Lifecycle Protection:
The `prevent_destroy = true` lifecycle rule provides the following protection:
- **Terraform Destroy**: Blocks `terraform destroy` command execution
- **Resource Deletion**: Prevents accidental resource removal
- **Data Protection**: Safeguards against unintentional data loss
- **Infrastructure Stability**: Maintains critical storage resources

### Override Protection:
To remove the bucket (if absolutely necessary):
1. Remove or comment out the `lifecycle` block
2. Run `terraform apply` to update the configuration
3. Then run `terraform destroy`

## 🧹 Cleanup (Protected)

**Standard cleanup will fail due to protection:**
```bash
terraform destroy  # This will FAIL due to prevent_destroy
```

**To force cleanup (use with extreme caution):**
1. Edit `main.tf` and remove the lifecycle block
2. Apply changes: `terraform apply`
3. Then destroy: `terraform destroy`

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **S3** - Object Storage and Data Management
- **Infrastructure Security** - Protection and Compliance
- **DevOps** - CI/CD Pipelines and Best Practices
- **Cloud Governance** - Resource Management and Policies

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

## 🔧 Terraform Lifecycle Rules

### Available Lifecycle Options:
- **prevent_destroy**: Prevents resource deletion
- **create_before_destroy**: Creates replacement before destroying original
- **ignore_changes**: Ignores changes to specified attributes
- **replace_triggered_by**: Forces replacement when referenced resources change

### Use Cases for prevent_destroy:
- **Critical Databases**: Protect production databases from accidental deletion
- **Storage Buckets**: Safeguard data storage resources
- **Network Infrastructure**: Preserve essential networking components
- **Security Resources**: Protect IAM roles, policies, and security groups

## 🔧 Best Practices

### File Organization:
- **main.tf**: Core resource definitions
- **variables.tf**: Input variable declarations
- **terraform.tfvars**: Variable value assignments
- **outputs.tf**: Output value definitions
- **versions.tf**: Provider version constraints (optional)

### Security Considerations:
- **Least Privilege**: Grant minimal required permissions
- **Version Control**: Store configurations in Git repositories
- **State Security**: Protect Terraform state files
- **Variable Sensitivity**: Mark sensitive variables appropriately

### Modular Design:
- **Separation of Concerns**: Organize code by functionality
- **Reusability**: Create modules for common patterns
- **Documentation**: Comment complex configurations
- **Validation**: Use variable validation rules

## 🔧 Troubleshooting

### Common Issues:
- **Bucket Name Conflicts**: S3 bucket names must be globally unique
- **Permission Errors**: Ensure AWS credentials have S3 permissions
- **Lifecycle Conflicts**: Cannot destroy resources with prevent_destroy enabled
- **State Lock**: Handle state file locking issues

### Validation Commands:
```bash
# Validate Terraform configuration
terraform validate

# Format Terraform files
terraform fmt

# Check for security issues
terraform plan -out=plan.out
```

### Testing Deletion Prevention:
```bash
# This should fail with lifecycle protection
terraform destroy

# Expected error message:
# Error: Instance cannot be destroyed
# Resource aws_s3_bucket.secure_bucket has lifecycle.prevent_destroy set
```

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS S3 Documentation](https://docs.aws.amazon.com/s3/)
- [Terraform Lifecycle Rules](https://www.terraform.io/docs/language/meta-arguments/lifecycle.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Best Practices](https://www.terraform.io/docs/cloud/guides/recommended-practices/index.html)

---

**Note**: This is a learning exercise designed to demonstrate Terraform lifecycle management and infrastructure protection. Always test configurations thoroughly and follow security best practices in production environments.