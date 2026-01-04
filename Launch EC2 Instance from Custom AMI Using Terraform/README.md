# Launch EC2 Instance from Custom AMI Using Terraform

## 📌 Task Objective

The objective of this task is to create an Amazon Machine Image (AMI) from an existing EC2 instance to enable backup and scalability. The AMI serves as a reusable image that captures the current state of the instance. Using this newly created AMI, a new EC2 instance is launched to validate that the image can be used reliably for scaling or recovery purposes. All resources are provisioned using Terraform, ensuring infrastructure consistency and repeatability.

## 📁 Directory Structure

```
Launch EC2 Instance from Custom AMI Using Terraform/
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
- **Source EC2 Instance** (`ec2`): Initial t2.micro instance for AMI creation
- **Custom AMI** (`xfusion_ami`): AMI created from the source instance
- **New EC2 Instance** (`xfusion_ec2_new`): Instance launched from the custom AMI

### Workflow:
1. **Create Source Instance** → Launch initial EC2 instance
2. **Create Custom AMI** → Generate AMI from source instance
3. **Launch New Instance** → Deploy new instance using custom AMI

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with EC2 and AMI permissions

### Deployment Steps

1. **Navigate to the project directory**
   ```bash
   cd "Launch EC2 Instance from Custom AMI Using Terraform/tf-files"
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
# Source EC2 Instance
resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"

  vpc_security_group_ids = [
    "sg-cbcfbc9b03f07c085"
  ]

  tags = {
    Name = "xfusion-ec2"
  }
}

# Create AMI from Source Instance
resource "aws_ami_from_instance" "xfusion_ami" {
  name               = "xfusion-ec2-ami"
  source_instance_id = aws_instance.ec2.id
}

# Launch New Instance from Custom AMI
resource "aws_instance" "xfusion_ec2_new" {
  ami           = aws_ami_from_instance.xfusion_ami.id
  instance_type = "t2.micro"

  vpc_security_group_ids = [
    "sg-cbcfbc9b03f07c085"
  ]

  tags = {
    Name = "xfusion-ec2-new"
  }
}
```

### outputs.tf
```hcl
output "KKE_ami_id" {
  value = aws_ami_from_instance.xfusion_ami.id
}

output "KKE_new_instance_id" {
  value = aws_instance.xfusion_ec2_new.id
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **KKE_ami_id**: The ID of the created custom AMI
- **KKE_new_instance_id**: The instance ID of the new EC2 instance launched from custom AMI

## ⚠️ Important Notes

- **AMI Creation Time**: Creating an AMI can take several minutes
- **Instance State**: The source instance will be temporarily stopped during AMI creation
- **Dependencies**: The new instance depends on the AMI creation completion
- **Security Groups**: Both instances use the same security group configuration

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

**Note**: The custom AMI will also be deleted during the destroy process.

## 📚 About KodeKloud

This project is part of the **KodeKloud** learning platform, which provides hands-on DevOps and cloud computing training. KodeKloud offers practical labs and real-world scenarios to help learners master technologies like:

- **Terraform** - Infrastructure as Code
- **AWS** - Cloud Services and Architecture
- **Kubernetes** - Container Orchestration
- **Docker** - Containerization
- **Ansible** - Configuration Management
- **DevOps** - CI/CD Pipelines and Best Practices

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

## 🔧 AMI Best Practices

### Creating AMIs:
- **Clean State**: Ensure the source instance is in a clean state
- **Remove Sensitive Data**: Clear logs, temporary files, and credentials
- **Update Software**: Apply latest patches before creating AMI
- **Test Thoroughly**: Validate AMI functionality before production use

### Using Custom AMIs:
- **Version Control**: Tag AMIs with version numbers
- **Documentation**: Document what's included in each AMI
- **Regular Updates**: Keep AMIs updated with security patches
- **Cost Management**: Delete unused AMIs to reduce storage costs

## 🔧 Troubleshooting

### Common Issues:
- **AMI Creation Timeout**: AMI creation can take 10-15 minutes
- **Instance State**: Source instance must be running or stopped (not terminated)
- **Permissions**: Ensure IAM permissions for AMI creation and EC2 operations
- **Security Groups**: Verify security group exists in the target region

### Validation Steps:
1. Check source instance is accessible
2. Verify AMI creation status in AWS Console
3. Confirm new instance launches successfully
4. Test application functionality on new instance

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS AMI Documentation](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/AMIs.html)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS EC2 Best Practices](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-best-practices.html)

---

**Note**: This is a learning exercise designed to demonstrate Terraform AMI management and EC2 instance deployment from custom images. Always follow security best practices and test thoroughly in production environments.