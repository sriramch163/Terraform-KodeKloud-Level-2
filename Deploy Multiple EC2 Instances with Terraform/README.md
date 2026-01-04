# Deploy Multiple EC2 Instances with Terraform

## 📌 Objective

The objective of this project is to provision multiple Amazon EC2 instances in AWS using Terraform with a scalable and standardized configuration. This setup ensures consistency through parameterization, reusability via variables and locals, and automation using Terraform best practices.

Specifically, this project:
- Provisions multiple EC2 instances using the `count` meta-argument
- Enforces a consistent naming convention for instances
- Uses Amazon Linux 2 AMI dynamically fetched via a data source
- Externalizes configuration using variables and tfvars
- Outputs the names of all created EC2 instances
- Ensures infrastructure state consistency with `terraform plan` showing no drift

## Directory Structure

```
Deploy Multiple EC2 Instances with Terraform/
├── Task/
│   ├── task - 1.1.png
│   └── task - 1.2.png
├── tf-files/
│   ├── locals.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── variables.tf
├── cmds.txt
└── outputs.png
```

## About KodeKloud

KodeKloud is a premier online learning platform that provides comprehensive hands-on training in DevOps, Cloud Computing, and Infrastructure as Code technologies. Their approach emphasizes practical learning through interactive labs, real-world scenarios, and expert instruction, enabling learners to gain valuable experience with industry-standard tools and practices.

## About Terraform

Terraform is HashiCorp's powerful open-source Infrastructure as Code (IaC) tool that enables you to define, provision, and manage cloud infrastructure using declarative configuration language. Key features include:

- **Declarative Syntax**: Define what you want, not how to achieve it
- **Resource Management**: Create, update, and destroy infrastructure resources
- **State Tracking**: Maintain current infrastructure state
- **Provider Ecosystem**: Support for 100+ cloud and service providers
- **Meta-Arguments**: Advanced resource configuration (count, for_each, depends_on)
- **Data Sources**: Query existing infrastructure and external APIs

## Infrastructure Components

### EC2 Instances
- **Count**: 3 instances (configurable via `KKE_INSTANCE_COUNT`)
- **Instance Type**: `t2.micro` (configurable via `KKE_INSTANCE_TYPE`)
- **AMI**: Amazon Linux 2 (dynamically fetched)
- **Key Pair**: `datacenter-key` (configurable via `KKE_KEY_NAME`)
- **Naming**: `datacenter-instance-1`, `datacenter-instance-2`, `datacenter-instance-3`

### Dynamic AMI Selection
- **Data Source**: `aws_ami.amazon_linux_2`
- **Filter**: Latest Amazon Linux 2 AMI
- **Architecture**: x86_64
- **Virtualization**: HVM

## File Descriptions

### main.tf
Contains the primary EC2 resource definition using the `count` meta-argument for multiple instance creation with consistent naming.

### variables.tf
Defines input variables:
- `KKE_INSTANCE_COUNT`: Number of instances to create
- `KKE_INSTANCE_TYPE`: EC2 instance type
- `KKE_KEY_NAME`: SSH key pair name
- `KKE_INSTANCE_PREFIX`: Naming prefix for instances

### terraform.tfvars
Provides actual values for variables:
- Instance count: 3
- Instance type: t2.micro
- Key name: datacenter-key
- Prefix: datacenter-instance

### locals.tf
Contains data source for dynamic AMI selection and local values for reusability.

### outputs.tf
Displays all created instance names using a for expression to iterate over the instance array.

## Terraform Concepts Demonstrated

### Count Meta-Argument
```hcl
resource "aws_instance" "kke_ec2" {
  count = var.KKE_INSTANCE_COUNT
  # ... other configuration
}
```
Creates multiple instances based on the count value.

### Dynamic Naming
```hcl
tags = {
  Name = "${var.KKE_INSTANCE_PREFIX}-${count.index + 1}"
}
```
Generates sequential names: instance-1, instance-2, instance-3.

### Data Sources
```hcl
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]
  # ... filters
}
```
Dynamically fetches the latest Amazon Linux 2 AMI.

### For Expressions
```hcl
output "kke_instance_names" {
  value = [
    for instance in aws_instance.kke_ec2 :
    instance.tags["Name"]
  ]
}
```
Extracts names from all created instances.

## Usage Instructions

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Plan the deployment**:
   ```bash
   terraform plan
   ```

3. **Apply the configuration**:
   ```bash
   terraform apply -auto-approve
   ```

4. **Verify deployment**:
   ```bash
   terraform plan
   ```
   Should show "No changes" after successful provisioning.

## Configuration Customization

### Modify Instance Count
Edit `terraform.tfvars`:
```hcl
KKE_INSTANCE_COUNT = 5  # Creates 5 instances instead of 3
```

### Change Instance Type
Edit `terraform.tfvars`:
```hcl
KKE_INSTANCE_TYPE = "t3.small"  # Upgrade to t3.small
```

### Update Naming Convention
Edit `terraform.tfvars`:
```hcl
KKE_INSTANCE_PREFIX = "web-server"  # Creates web-server-1, web-server-2, etc.
```

## Expected Outputs

```
kke_instance_names = [
  "datacenter-instance-1",
  "datacenter-instance-2",
  "datacenter-instance-3"
]
```

## Best Practices Implemented

1. **Variable Externalization**: All configurable values in variables.tf
2. **Dynamic Resource Selection**: AMI fetched via data source
3. **Consistent Naming**: Standardized naming convention
4. **Resource Scaling**: Easy scaling via count parameter
5. **Output Visibility**: Clear output of created resources
6. **State Management**: Proper Terraform state handling

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- SSH key pair created in AWS (datacenter-key)
- IAM permissions for EC2 operations

## Scaling Considerations

### Horizontal Scaling
- Increase `KKE_INSTANCE_COUNT` for more instances
- Consider load balancing for distributed applications
- Monitor AWS service limits

### Vertical Scaling
- Modify `KKE_INSTANCE_TYPE` for different performance tiers
- Consider memory and CPU requirements
- Evaluate cost implications

## Learning Outcomes

- Master Terraform count meta-argument
- Understand dynamic resource creation
- Learn variable and output management
- Practice Infrastructure as Code principles
- Implement scalable infrastructure patterns

## Advanced Extensions

### Potential Enhancements
1. **Load Balancer**: Add Application Load Balancer
2. **Auto Scaling**: Implement Auto Scaling Groups
3. **Monitoring**: Add CloudWatch monitoring
4. **Security Groups**: Create custom security groups
5. **User Data**: Add instance initialization scripts