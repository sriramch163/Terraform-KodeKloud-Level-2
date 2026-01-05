# Test Directory - Certificate Exam Solutions

This directory contains solutions for 8 tasks from the Terraform certification exam practice. Each task demonstrates specific Terraform concepts and AWS resource management.

## Tasks Overview

### Task 1
- **Focus**: Basic Terraform configuration
- **Resources**: Core infrastructure setup

### Task 2  
- **Focus**: EC2 instance management
- **Resources**: Compute resources

### Task 3
- **Focus**: VPC and networking
- **Resources**: Network infrastructure

### Task 4
- **Focus**: Command execution and validation
- **Resources**: Administrative tasks

### Task 5
- **Focus**: Advanced resource configuration
- **Resources**: Complex infrastructure patterns

### Task 6
- **Focus**: Multi-resource deployment
- **Resources**: Integrated AWS services

### Task 7
- **Focus**: Data streaming and monitoring
- **Resources**: Kinesis and CloudWatch integration

### Task 8
- **Focus**: Storage and lifecycle management
- **Resources**: S3 bucket configuration

## Structure

Each task follows a consistent structure:
```
Task - X/
├── Task/
│   └── task.png          # Task requirements screenshot
├── tf-files/
│   ├── main.tf          # Main Terraform configuration
│   ├── outputs.tf       # Output definitions
│   ├── variables.tf     # Variable definitions
│   └── terraform.tfvars # Variable values (when applicable)
└── Commands/            # Command screenshots (when applicable)
    └── cmds.png
```

## Usage

1. Navigate to the specific task directory
2. Review the task requirements in the Task folder
3. Examine the Terraform files in tf-files directory
4. Execute the Terraform commands:
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## Prerequisites

- Terraform installed
- AWS CLI configured
- Appropriate AWS permissions
- Basic understanding of Terraform and AWS services