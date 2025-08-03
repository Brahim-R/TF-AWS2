# Terraform Project

This project is a modularized Terraform configuration for deploying infrastructure on AWS. It includes modules for creating a Virtual Private Cloud (VPC), EC2 instances, RDS databases, and S3 buckets.

## Project Structure

```
terraform-project
├── modules
│   ├── vpc
│   ├── ec2
│   ├── rds
│   └── s3
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
└── backend.tf
```

## Modules

### VPC Module
- **Path:** `modules/vpc`
- **Description:** This module creates a VPC and associated subnets.
- **Variables:** Accepts variables such as VPC CIDR block.
- **Outputs:** Provides outputs like VPC ID and subnet IDs.

### EC2 Module
- **Path:** `modules/ec2`
- **Description:** This module provisions EC2 instances and their security groups.
- **Variables:** Accepts variables such as instance type and key name.
- **Outputs:** Provides outputs like instance ID and public IP.

### RDS Module
- **Path:** `modules/rds`
- **Description:** This module creates an RDS instance with the necessary configurations.
- **Variables:** Accepts variables such as database username and password.
- **Outputs:** Provides outputs like database endpoint and instance ID.

### S3 Module
- **Path:** `modules/s3`
- **Description:** This module provisions an S3 bucket.
- **Variables:** Accepts variables such as bucket name.
- **Outputs:** Provides outputs like bucket name and ARN.

## Usage

1. **Clone the repository:**
   ```
   git clone <repository-url>
   cd terraform-project
   ```

2. **Initialize Terraform:**
   ```
   terraform init
   ```

3. **Plan the deployment:**
   ```
   terraform plan
   ```

4. **Apply the configuration:**
   ```
   terraform apply
   ```

5. **Destroy the infrastructure:**
   ```
   terraform destroy
   ```

## Requirements

- Terraform 1.x
- AWS account with appropriate permissions

## Notes

- Ensure that your AWS credentials are configured properly.
- Modify the `terraform.tfvars` file to set your specific variable values before applying the configuration.