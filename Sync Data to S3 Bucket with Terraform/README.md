# Sync Data to S3 Bucket with Terraform

## 📌 Task Objective

The objective of this task is to migrate data from an existing Amazon S3 bucket to a newly created private S3 bucket as part of a data migration initiative. The task ensures that all objects from the source bucket are accurately copied to the destination bucket without data loss or corruption. Terraform is used to provision the new bucket, manage access control, and perform the data migration in a controlled and repeatable manner. Post-migration, both buckets must contain identical data to ensure consistency and integrity.

## 📁 Directory Structure

```
Sync Data to S3 Bucket with Terraform/
├── Task/
│   ├── task - 1.1.png           # Task requirements screenshot (part 1)
│   └── task - 1.2.png           # Task requirements screenshot (part 2)
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration
│   ├── outputs.tf               # Output definitions
│   └── variables.tf             # Variable definitions
├── cmds.txt                     # Terraform commands reference
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **Source S3 Bucket** (`wordpress_bucket`): Existing bucket containing data to migrate
- **Destination S3 Bucket** (`new_bucket`): New private bucket for migrated data
- **Bucket ACLs**: Private access control for both buckets
- **Data Migration**: Automated sync process using AWS CLI

### Migration Workflow:
1. **Create Source Bucket** → Reference existing bucket with data
2. **Create Destination Bucket** → Provision new private bucket
3. **Configure ACLs** → Set private access on both buckets
4. **Sync Data** → Copy all objects from source to destination

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with S3 permissions
- Source bucket must exist and contain data

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Sync Data to S3 Bucket with Terraform/tf-files"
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
# Source S3 Bucket (existing)
resource "aws_s3_bucket" "wordpress_bucket" {
  bucket = "datacenter-s3-19660"
}

resource "aws_s3_bucket_acl" "wordpress_bucket_acl" {
  bucket = aws_s3_bucket.wordpress_bucket.id
  acl    = "private"
}

# Destination S3 Bucket (new)
resource "aws_s3_bucket" "new_bucket" {
  bucket = var.KKE_BUCKET
}

resource "aws_s3_bucket_acl" "new_bucket_acl" {
  bucket = aws_s3_bucket.new_bucket.id
  acl    = "private"
}

# Data Migration Process
resource "null_resource" "data_migration" {
  triggers = {
    bucket_id = aws_s3_bucket.new_bucket.id
  }

  provisioner "local-exec" {
    command = "aws s3 sync s3://${aws_s3_bucket.wordpress_bucket.bucket} s3://${aws_s3_bucket.new_bucket.id}"
  }

  depends_on = [aws_s3_bucket.new_bucket]
}
```

### variables.tf
```hcl
variable "KKE_BUCKET" {
  description = "The name for the new bucket created"
  type        = string
  default     = "datacenter-sync-20354"
}
```

### outputs.tf
```hcl
output "new_kke_bucket_name" {
  description = "The name of the new bucket created."
  value       = aws_s3_bucket.new_bucket.id
}

output "new_kke_bucket_acl" {
  description = "The ACL of the new bucket created."
  value       = aws_s3_bucket_acl.new_bucket_acl.acl
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **new_kke_bucket_name**: The name of the newly created destination bucket
- **new_kke_bucket_acl**: The ACL setting (private) of the new bucket

## 📊 Migration Process

### AWS S3 Sync Command:
```bash
aws s3 sync s3://datacenter-s3-19660 s3://datacenter-sync-20354
```

### Key Features:
- **Incremental Sync**: Only copies new or modified objects
- **Metadata Preservation**: Maintains object metadata during transfer
- **Error Handling**: Built-in retry logic for failed transfers
- **Progress Tracking**: Real-time transfer status

### Validation:
- Compare object counts between source and destination
- Verify file sizes and checksums
- Test access permissions on migrated objects

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Warning**: This will delete the destination bucket and all migrated data. Ensure data is backed up elsewhere if needed.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **S3** - Object Storage and Data Management
- **Data Migration** - Cloud Migration Strategies
- **DevOps** - CI/CD Pipelines and Best Practices
- **Cloud Storage** - Backup and Disaster Recovery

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

## 🔧 S3 Migration Best Practices

### Pre-Migration:
- **Inventory Source Data**: Document all objects and their metadata
- **Estimate Costs**: Calculate transfer and storage costs
- **Plan Downtime**: Schedule migration during low-usage periods
- **Backup Strategy**: Ensure source data is backed up

### During Migration:
- **Monitor Progress**: Track transfer rates and error logs
- **Bandwidth Management**: Consider using S3 Transfer Acceleration
- **Parallel Transfers**: Use multipart uploads for large files
- **Error Handling**: Implement retry logic for failed transfers

### Post-Migration:
- **Data Validation**: Compare checksums and object counts
- **Access Testing**: Verify applications can access migrated data
- **Performance Testing**: Ensure acceptable response times
- **Documentation**: Update system documentation with new bucket details

## 🔧 Troubleshooting

### Common Issues:
- **Permission Errors**: Ensure AWS credentials have S3 read/write permissions
- **Bucket Naming**: S3 bucket names must be globally unique
- **Large File Transfers**: Consider multipart upload for files >100MB
- **Network Timeouts**: Implement retry logic for unstable connections

### Validation Commands:
```bash
# List objects in source bucket
aws s3 ls s3://datacenter-s3-19660 --recursive

# List objects in destination bucket
aws s3 ls s3://datacenter-sync-20354 --recursive

# Compare object counts
aws s3 ls s3://source-bucket --recursive | wc -l
aws s3 ls s3://destination-bucket --recursive | wc -l
```

### Performance Optimization:
- **Parallel Transfers**: Use `--cli-max-bandwidth` to control transfer speed
- **Retry Configuration**: Set appropriate retry limits for network issues
- **Storage Classes**: Consider appropriate storage class for migrated data
- **Lifecycle Policies**: Implement policies for cost optimization

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS S3 Documentation](https://docs.aws.amazon.com/s3/)
- [AWS CLI S3 Commands](https://docs.aws.amazon.com/cli/latest/reference/s3/)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [S3 Migration Best Practices](https://docs.aws.amazon.com/s3/latest/userguide/migration-best-practices.html)

---

**Note**: This is a learning exercise designed to demonstrate Terraform-based S3 data migration. Always test migration processes thoroughly and follow security best practices in production environments.