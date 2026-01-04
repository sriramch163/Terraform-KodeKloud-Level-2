# Create VPC and Subnet Using Terraform

## Objective

The objective of this task is to ensure proper resource provisioning order in Terraform by explicitly defining a dependency between an AWS VPC and a Subnet using the `depends_on` argument. This guarantees that the VPC is created before the Subnet, even when Terraform's implicit dependency graph might already infer it.

## Task Breakdown

- Create an AWS VPC named `xfusion-vpc`
- Create an AWS Subnet named `xfusion-subnet`
- Explicitly define a dependency so the Subnet depends on the VPC using `depends_on`
- Provision both VPC and Subnet only in `main.tf` (no separate resource files)
- Define variables in `variables.tf`: `KKE_VPC_NAME` and `KKE_SUBNET_NAME`
- Provide variable values via `terraform.tfvars`
- Output the VPC and Subnet names using `outputs.tf`: `kke_vpc_name` and `kke_subnet_name`

## Directory Structure

```
Create VPC and Subnet Using Terraform/
├── Task/
│   └── task.png
├── tf-files/
│   ├── main.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── variables.tf
├── tf-ss/
│   ├── main-tf.png
│   ├── outputs-tf.png
│   ├── terraform-tfvars.png
│   └── variables-tf.png
├── cmds.txt
└── README.md
```

## About KodeKloud

KodeKloud is a leading online learning platform that provides hands-on training for DevOps, Cloud Computing, and Infrastructure as Code technologies. Their practical approach helps learners gain real-world experience through interactive labs and scenarios.

## About Terraform

Terraform is an open-source Infrastructure as Code (IaC) tool developed by HashiCorp. It allows you to define and provision infrastructure using a declarative configuration language. Key features include:

- **Declarative Configuration**: Define what you want, not how to get there
- **Provider Ecosystem**: Support for multiple cloud providers (AWS, Azure, GCP, etc.)
- **State Management**: Tracks the current state of your infrastructure
- **Plan and Apply**: Preview changes before applying them
- **Resource Dependencies**: Automatically manages resource creation order

## File Descriptions

### main.tf
Contains the main resource definitions for AWS VPC and Subnet with explicit dependency using `depends_on`.

### variables.tf
Defines input variables for VPC and Subnet names with descriptions and types.

### terraform.tfvars
Provides actual values for the variables defined in `variables.tf`.

### outputs.tf
Defines output values that will be displayed after successful terraform apply.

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

4. **Destroy resources** (when needed):
   ```bash
   terraform destroy
   ```

## Key Learning Points

- **Explicit Dependencies**: Using `depends_on` to ensure proper resource creation order
- **Variable Management**: Separating configuration from values using variables and tfvars files
- **Output Values**: Displaying important information after resource creation
- **Best Practices**: Organizing Terraform code into separate files for maintainability

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform installed (version 0.12 or later)
- Basic understanding of AWS VPC and Subnet concepts

## Expected Outputs

After successful execution, you should see:
- `kke_vpc_name = "xfusion-vpc"`
- `kke_subnet_name = "xfusion-subnet"`

## Notes

This configuration creates resources in the default AWS region configured in your AWS CLI. The VPC uses CIDR block `10.0.0.0/16` and the subnet uses `10.0.1.0/24`.