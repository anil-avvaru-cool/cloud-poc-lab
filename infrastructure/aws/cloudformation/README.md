# AWS CloudFormation Templates

This directory contains CloudFormation templates for deploying AWS resources.

## Structure

- `foundations/` - Core IAM roles, policies, and foundational resources
- `services/` - Service-specific stacks (Bedrock, Lambda, etc.)
- `parameters/` - Parameter files for different environments
- `outputs.yaml` - Reference document for stack outputs

## Stacks

### Foundations
- `bedrock-access.yaml` - IAM roles for Bedrock access
- `common-roles.yaml` - Common IAM roles and policies

### Services
- `bedrock-kb.yaml` - Bedrock Knowledge Base
- `bedrock-agent.yaml` - Bedrock Agent configuration
- `lambda-functions.yaml` - Lambda support functions

## Deployment

Use the PowerShell scripts in `../scripts/` for deployment.

```powershell
# Deploy foundation stack
.\..\..\scripts\deploy-cloudformation.ps1 -Stack "bedrock-access" -Env "poc"

# Deploy service stack
.\..\..\scripts\deploy-cloudformation.ps1 -Stack "bedrock-kb" -Env "poc"
```

## Parameters

Each environment has its own parameter file:
- `poc.params.json` - POC environment parameters
- `dev.params.json` - Development environment parameters

## Deletion

All stacks can be deleted with a single command:

```powershell
.\..\..\scripts\delete-cloudformation.ps1 -Env "poc"
```
