# AWS Terraform Configuration

This directory contains Terraform configurations for AWS resources.

## Structure

- `modules/` - Reusable Terraform modules
- `environments/` - Environment-specific configurations (poc, dev, prod)
- `main.tf` - Main Terraform configuration
- `variables.tf` - Input variables
- `outputs.tf` - Output values

## Quick Start

```powershell
cd infrastructure/aws/terraform

# Initialize Terraform
terraform init

# Plan deployment
terraform plan -var-file="environments/poc/terraform.tfvars"

# Apply configuration
terraform apply -var-file="environments/poc/terraform.tfvars"

# Destroy resources
terraform destroy -var-file="environments/poc/terraform.tfvars"
```

## Note

Terraform support is planned for future phases. CloudFormation is the current standard.
