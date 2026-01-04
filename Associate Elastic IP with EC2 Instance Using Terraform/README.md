# Associate Elastic IP with EC2 Instance Using Terraform

## 📌 Task Objective

The objective of this task is to provision an AWS EC2 instance with a stable and consistent public IP address to support application hosting requirements. This is achieved by creating an EC2 instance using a Linux-based AMI and associating it with an Elastic IP (EIP). The setup ensures reliable external access to the application by preventing public IP changes during instance restarts or lifecycle events. All resources are provisioned using Terraform following infrastructure-as-code best practices, with clear outputs exposing the instance name and Elastic IP address.

## 📁 Directory Structure

```
Associate Elastic IP with EC2 Instance Using Terraform/
├── Task/
│   └── task.png                 # Task requirements screenshot
├── tf-files/
│   ├── main.tf                  # Main Terraform configuration
│   └── outputs.tf               # Output definitions
├── output.png                   # Execution results screenshot
└── README.md                    # Project documentation
```

## 🏗️ Infrastructure Components

### AWS Resources Created:
- **EC2 Instance** (`nautilus_ec2`): t2.micro instance running Linux AMI
- **Elastic IP** (`nautilus_eip`): Static public IP address associated with the EC2 instance

### Key Features:
- ✅ Consistent public IP address across instance restarts
- ✅ Infrastructure as Code using Terraform
- ✅ Proper resource tagging for identification
- ✅ Output values for easy reference

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- AWS account with EC2 and VPC permissions

### Deployment Steps

1. **Clone/Navigate to the project directory**
   ```bash
   cd "Associate Elastic IP with EC2 Instance Using Terraform/tf-files"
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
resource "aws_instance" "nautilus_ec2" {
  ami           = "ami-0fc5d935ebf8bc3bc"
  instance_type = "t2.micro"

  tags = {
    Name = "nautilus-ec2"
  }
}

resource "aws_eip" "nautilus_eip" {
  instance = aws_instance.nautilus_ec2.id

  tags = {
    Name = "nautilus-eip"
  }
}
```

### outputs.tf
```hcl
output "KKE_instance_name" {
  value = aws_instance.nautilus_ec2.tags["Name"]
}

output "KKE_eip" {
  value = aws_eip.nautilus_eip.public_ip
}
```

## 🎯 Expected Outputs

After successful deployment, you'll receive:
- **KKE_instance_name**: The name tag of the created EC2 instance
- **KKE_eip**: The public IP address of the Elastic IP

## 🧹 Cleanup

To destroy the created resources:
```bash
terraform destroy
```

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

## 🔧 Troubleshooting

### Common Issues:
- **AMI not found**: Ensure the AMI ID is available in your AWS region
- **Insufficient permissions**: Verify AWS credentials have EC2 and VPC permissions
- **Resource limits**: Check AWS service limits for EC2 instances and Elastic IPs

### Best Practices:
- Always run `terraform plan` before `terraform apply`
- Use version control for Terraform configurations
- Implement proper state file management
- Tag resources consistently for better organization

## 📖 Learning Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS EC2 Documentation](https://docs.aws.amazon.com/ec2/)
- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

---

**Note**: This is a learning exercise designed to demonstrate Terraform basics and AWS EC2 with Elastic IP association. Always follow security best practices in production environments.