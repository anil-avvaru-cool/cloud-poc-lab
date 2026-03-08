# AWS CloudFormation Templates

This directory contains CloudFormation templates for deploying AWS resources.

## Structure

- `foundations/` - Core IAM roles, policies, and foundational resources
- `services/` - Service-specific stacks (Bedrock, Lambda, etc.)
- `parameters/` - Parameter files for different environments
- `outputs.yaml` - Reference document for stack outputs

## Stacks

### Foundations
- `bedrock-foundation.yaml` - IAM roles for Bedrock access (Phase 1: Foundation Setup)

### Services
- `bedrock-kb.yaml` - Bedrock Knowledge Base (Phase 2)
- `bedrock-agent.yaml` - Bedrock Agent configuration (Phase 2)
- `lambda-functions.yaml` - Lambda support functions

## Deployment

Use the PowerShell scripts in `../scripts/` for deployment.

### Phase 1: Foundation Setup

```powershell
# Deploy foundation stack
.\deploy-bedrock-foundation.ps1

# Or with custom parameters
.\deploy-bedrock-foundation.ps1 -EnvironmentName "my-poc" -StackName "my-bedrock-foundation"
```

**Note**: After deployment, enable Bedrock model access manually in the AWS Console:
- Go to AWS Bedrock console > Model access
- Enable desired models (e.g., Titan, Claude)

## Parameters

Each environment has its own parameter file:
- `poc.params.json` - POC environment parameters
- `dev.params.json` - Development environment parameters

## Deletion

All stacks can be deleted with a single command:

### Phase 1: Foundation Setup

```powershell
# Delete foundation stack
.\delete-bedrock-foundation.ps1

# Or with custom stack name
.\delete-bedrock-foundation.ps1 -StackName "my-bedrock-foundation"
```
