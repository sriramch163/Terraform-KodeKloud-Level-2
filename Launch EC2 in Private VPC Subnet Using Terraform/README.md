# Launch EC2 in Private VPC Subnet Using Terraform

## 🎯 Objective of the Task

The objective of this task is to provision a secure and isolated AWS environment using Terraform by:

- Creating a private VPC with a defined CIDR block
- Creating a private subnet inside the VPC with no public IP auto-assignment
- Launching an EC2 instance within the private subnet
- Restricting EC2 access so that traffic is allowed only from within the VPC CIDR
- Structuring the Terraform configuration using:
  - `main.tf` → resource definitions
  - `variables.tf` → input variables
  - `outputs.tf` → output values
- Ensuring `terraform plan` shows No changes after successful provisioning

This setup ensures network isolation, internal-only access, and secure infrastructure management.

## Directory Structure

```
Launch EC2 in Private VPC Subnet Using Terraform/
├── Task/
│   ├── task - 1.1.png
│   └── task - 1.2.png
├── tf-files/
│   ├── main.tf
│   ├── outputs.tf
│   └── variables.tf
├── cmds.txt
└── README.md
```

## About KodeKloud

KodeKloud is a premier online learning platform specializing in hands-on DevOps, Cloud Computing, and Infrastructure as Code training. Their practical approach emphasizes real-world scenarios and interactive labs, helping learners master complex technologies through guided practice and expert instruction.

## About Terraform

Terraform is HashiCorp's open-source Infrastructure as Code (IaC) tool that enables you to safely and predictably create, change, and improve infrastructure. Key benefits include:

- **Declarative Configuration**: Define desired infrastructure state
- **Multi-Cloud Support**: Works with AWS, Azure, GCP, and 100+ providers
- **State Management**: Tracks infrastructure changes and dependencies
- **Plan & Apply Workflow**: Preview changes before execution
- **Resource Graph**: Automatically determines resource creation order

## Infrastructure Components

### VPC (Virtual Private Cloud)
- **Name**: `nautilus-priv-vpc`
- **CIDR Block**: `10.0.0.0/16` (configurable via variables)
- **Purpose**: Provides isolated network environment

### Private Subnet
- **Name**: `nautilus-priv-subnet`
- **CIDR Block**: `10.0.1.0/24` (configurable via variables)
- **Auto-assign Public IP**: Disabled for security
- **Purpose**: Hosts EC2 instance with no internet access

### Security Group
- **Name**: `nautilus-priv-sg`
- **Ingress**: All traffic from VPC CIDR only
- **Egress**: All outbound traffic allowed
- **Purpose**: Network-level security for EC2 instance

### EC2 Instance
- **Name**: `nautilus-priv-ec2`
- **AMI**: Amazon Linux 2 (`ami-0c02fb55956c7d316`)
- **Instance Type**: `t2.micro`
- **Network**: Private subnet with security group attached

## File Descriptions

### main.tf
Contains all resource definitions including VPC, subnet, security group, and EC2 instance with proper dependencies.

### variables.tf
Defines configurable parameters:
- `KKE_VPC_CIDR`: VPC CIDR block (default: 10.0.0.0/16)
- `KKE_SUBNET_CIDR`: Subnet CIDR block (default: 10.0.1.0/24)

### outputs.tf
Displays important resource information:
- `KKE_vpc_name`: VPC name
- `KKE_subnet_name`: Subnet name
- `KKE_ec2_private`: EC2 instance name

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
   terraform apply
   ```

4. **Verify no drift**:
   ```bash
   terraform plan
   ```
   Should show "No changes" after successful provisioning.

## Security Features

- **Network Isolation**: EC2 instance has no public IP
- **VPC-Only Access**: Security group restricts traffic to VPC CIDR
- **Private Subnet**: No internet gateway attachment
- **Controlled Egress**: Outbound traffic allowed for updates/patches

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12+)
- IAM permissions for VPC, EC2, and Security Group operations

## Expected Outputs

```
KKE_vpc_name = "nautilus-priv-vpc"
KKE_subnet_name = "nautilus-priv-subnet"
KKE_ec2_private = "nautilus-priv-ec2"
```

## Learning Outcomes

- Understanding private network architecture in AWS
- Implementing security best practices with Terraform
- Managing resource dependencies and state
- Creating isolated, secure cloud environments