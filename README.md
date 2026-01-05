# Terraform-KodeKloud-Level-2

This repository contains comprehensive Terraform solutions and practice exercises from KodeKloud's Level 2 certification course. It includes 20 hands-on tasks plus 8 additional certificate exam practice tasks.

## About KodeKloud

KodeKloud is a leading online learning platform specializing in DevOps, Cloud Computing, and Infrastructure as Code training. Their hands-on approach provides practical experience with real-world scenarios using interactive labs and exercises.

## Repository Structure

### Main Tasks (1-20)
Complete solutions for KodeKloud Level 2 Terraform course tasks:

1. **Create VPC and Subnet Using Terraform** - VPC and networking fundamentals
2. **Launch EC2 in Private VPC Subnet Using Terraform** - Private subnet EC2 deployment
3. **Replace Existing EC2 Instance via Terraform** - Resource replacement strategies
4. **Deploy Multiple EC2 Instances with Terraform** - Multi-instance deployment patterns
5. **Associate Elastic IP with EC2 Instance Using Terraform** - Elastic IP management
6. **Launch EC2 Instance from Custom AMI Using Terraform** - Custom AMI utilization
7. **Stream Kinesis Data to CloudWatch Using Terraform** - Data streaming setup
8. **Sync Data to S3 Bucket with Terraform** - S3 data synchronization
9. **Prevent S3 Bucket Deletion via Terraform** - Resource protection mechanisms
10. **Grant EC2 Access to S3 Bucket Using Terraform** - IAM and S3 integration
11. **Implement S3 Lifecycle Management Policy Using Terraform** - S3 lifecycle policies
12. **Integrate SNS with SQS for Messaging Using Terraform** - Messaging service integration
13. **Attach IAM Role with Inline Policy Using Terraform** - IAM role management
14. **Provision IAM User with Terraform** - IAM user creation and management
15. **Attach IAM Policy for DynamoDB Access Using Terraform** - DynamoDB permissions
16. **Send Notifications from IAM Events to SNS Using Terraform** - Event-driven notifications
17. **Access Secrets Manager with IAM Role Using Terraform** - Secrets management
18. **Create and Configure Alarm Using CloudWatch Using Terraform** - CloudWatch monitoring
19. **Configure CloudWatch to Trigger SNS Alerts Using Terraform** - Alert automation
20. **Create DynamoDB Table Using CloudFormation Using Terraform** - DynamoDB with CloudFormation

### Test Directory
Contains 8 additional certificate exam practice tasks focusing on:
- Core Terraform concepts
- AWS resource management
- Infrastructure as Code best practices
- Real-world deployment scenarios

## Task Structure

Each task directory contains:
```
Task Name/
├── Task/                 # Task requirements and screenshots
├── tf-files/            # Terraform configuration files
│   ├── main.tf         # Main configuration
│   ├── variables.tf    # Variable definitions
│   ├── outputs.tf      # Output definitions
│   └── terraform.tfvars # Variable values (when applicable)
├── Commands/           # Command execution screenshots (when applicable)
├── cmds.txt           # Command reference
├── output.png         # Execution results
└── README.md          # Task-specific documentation
```

## Prerequisites

- **Terraform** (>= 1.0)
- **AWS CLI** configured with appropriate credentials
- **AWS Account** with necessary permissions
- Basic knowledge of:
  - Terraform syntax and concepts
  - AWS services (EC2, VPC, S3, IAM, etc.)
  - Infrastructure as Code principles

## Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd Terraform-KodeKloud-Level-2
   ```

2. **Choose a task directory**
   ```bash
   cd "Task Name"
   ```

3. **Review task requirements**
   - Check the Task folder for requirements
   - Read the README.md for specific instructions

4. **Execute Terraform**
   ```bash
   cd tf-files
   terraform init
   terraform plan
   terraform apply
   ```

5. **Verify results**
   - Check AWS console for created resources
   - Compare with expected outputs

## Key Learning Outcomes

- **Infrastructure as Code**: Master Terraform syntax and best practices
- **AWS Services**: Hands-on experience with core AWS services
- **Resource Management**: Learn resource lifecycle and dependencies
- **Security**: Implement IAM roles, policies, and secure configurations
- **Monitoring**: Set up CloudWatch alarms and notifications
- **Storage**: Configure S3 buckets with lifecycle policies
- **Networking**: Design VPCs, subnets, and security groups
- **Automation**: Create reusable and maintainable infrastructure code

## Contributing

This repository serves as a learning resource. Feel free to:
- Report issues or improvements
- Share alternative solutions
- Add documentation enhancements

## Resources

- [KodeKloud Platform](https://kodekloud.com/)
- [Terraform Documentation](https://www.terraform.io/docs/)
- [AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

## License

Educational use - Please respect KodeKloud's terms of service and intellectual property.