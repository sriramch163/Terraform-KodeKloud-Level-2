# Replace Existing EC2 Instance via Terraform

## 🎯 Objective of the Task

The objective of this task is to demonstrate Terraform's forced resource recreation capability by using the `-replace` option to destroy and recreate an existing EC2 instance without modifying its Terraform configuration. This validates infrastructure resilience, confirms correct state handling, and ensures that Terraform can recreate resources on demand while maintaining configuration integrity. The successful outcome is a new EC2 instance with a different Instance ID, followed by a clean Terraform state where `terraform plan` reports no changes.

## Directory Structure

```
Replace Existing EC2 Instance via Terraform/
├── Commands/
│   ├── check the resrc name.png
│   ├── see changes.png
│   ├── tf apply.png
│   └── tf init.png
├── Task/
│   └── task.png
├── cmds.txt
└── README.md
```

## About KodeKloud

KodeKloud is a leading online education platform that specializes in hands-on training for DevOps, Cloud Computing, and Infrastructure as Code technologies. Their methodology focuses on practical learning through real-world scenarios, interactive labs, and expert-guided instruction, making complex concepts accessible and applicable.

## About Terraform

Terraform is an open-source Infrastructure as Code (IaC) tool developed by HashiCorp that allows you to define, provision, and manage infrastructure using declarative configuration files. Key capabilities include:

- **Infrastructure as Code**: Version-controlled infrastructure definitions
- **State Management**: Tracks current infrastructure state
- **Resource Lifecycle**: Create, update, and destroy resources
- **Force Replacement**: Recreate resources without configuration changes
- **Plan Validation**: Preview changes before execution
- **Provider Ecosystem**: Support for multiple cloud platforms

## Terraform Replace Functionality

### What is `-replace`?
The `-replace` option (formerly `taint` in older versions) forces Terraform to destroy and recreate a specific resource, even when no configuration changes exist. This is useful for:

- Testing infrastructure resilience
- Forcing updates that require recreation
- Recovering from corrupted instances
- Validating disaster recovery procedures

### Command Syntax
```bash
terraform apply -replace="resource_type.resource_name"
```

## Use Cases for Resource Replacement

1. **Infrastructure Testing**: Validate that applications can handle instance replacement
2. **Security Updates**: Force recreation with latest AMI or security patches
3. **Performance Issues**: Replace potentially corrupted or degraded instances
4. **Compliance Requirements**: Ensure instances meet current standards
5. **Disaster Recovery**: Test and validate recovery procedures

## Workflow Process

### Step 1: Initial State
- Existing EC2 instance running in AWS
- Terraform state file tracking the instance
- Configuration files unchanged

### Step 2: Force Replacement
```bash
terraform apply -replace="aws_instance.instance_name"
```

### Step 3: Validation
- New instance created with different Instance ID
- Old instance terminated
- `terraform plan` shows no changes

## Expected Outcomes

### Before Replacement
- Instance ID: `i-1234567890abcdef0` (example)
- State: Running
- Configuration: Unchanged

### After Replacement
- Instance ID: `i-0987654321fedcba0` (example - different)
- State: Running
- Configuration: Unchanged
- Terraform Plan: No changes detected

## Commands Reference

### Basic Terraform Commands
```bash
# Initialize Terraform
terraform init

# Plan changes
terraform plan

# Apply with force replacement
terraform apply -replace="aws_instance.example"

# Verify no drift
terraform plan
```

### Verification Commands
```bash
# Check instance details
aws ec2 describe-instances --instance-ids i-xxxxxxxxx

# Validate Terraform state
terraform show

# List resources in state
terraform state list
```

## Best Practices

1. **Backup State**: Always backup terraform.tfstate before major operations
2. **Plan First**: Use `terraform plan -replace` to preview changes
3. **Target Specific Resources**: Be precise with resource targeting
4. **Monitor Applications**: Ensure applications handle instance replacement gracefully
5. **Document Changes**: Keep records of when and why replacements occur

## Prerequisites

- Existing Terraform-managed EC2 instance
- AWS CLI configured with appropriate permissions
- Terraform installed and initialized
- Understanding of Terraform state management

## Learning Outcomes

- Master Terraform's resource lifecycle management
- Understand forced resource recreation scenarios
- Practice infrastructure resilience testing
- Learn state management best practices
- Validate disaster recovery procedures

## Troubleshooting

### Common Issues
- **State Lock**: Ensure no other Terraform operations are running
- **Permissions**: Verify AWS credentials have EC2 management rights
- **Dependencies**: Check for resources that depend on the instance
- **Network**: Ensure replacement instance can access required resources

### Recovery Steps
1. Check Terraform state: `terraform state list`
2. Validate configuration: `terraform validate`
3. Force unlock if needed: `terraform force-unlock LOCK_ID`
4. Re-run replacement: `terraform apply -replace="resource"`

## Security Considerations

- **Data Loss**: Ensure no critical data exists only on the instance
- **Network Security**: Verify security groups remain properly configured
- **Access Keys**: Rotate any instance-specific credentials
- **Monitoring**: Update monitoring systems with new instance details