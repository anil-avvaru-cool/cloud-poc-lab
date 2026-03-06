# Git Folder Structure - Cloud POC Lab

## Overview
Minimal, extensible folder structure designed to support multiple cloud providers and Infrastructure-as-Code (IaC) tools. The structure separates concerns by cloud provider and IaC tool, allowing horizontal scaling.

## Folder Structure

```
cloud-poc-lab/
├── .git/                           # Git repository
├── .gitignore                      # Git ignore rules
├── doc/                            # Documentation
│   ├── Instructions.md             # Project instructions
│   ├── FOLDER_STRUCTURE.md         # This file
│   ├── aws_strategy.md             # AWS-specific strategy
│   └── changelog/                  # Change log for all modifications
│       └── .gitkeep
│
├── infrastructure/                 # Root IaC directory
│   │
│   ├── aws/                        # AWS cloud resources
│   │   ├── cloudformation/         # AWS CloudFormation templates
│   │   │   ├── foundations/        # Core IAM, roles, policies
│   │   │   │   ├── bedrock-access.yaml
│   │   │   │   └── common-roles.yaml
│   │   │   ├── services/           # Service-specific stacks
│   │   │   │   ├── bedrock-kb.yaml
│   │   │   │   ├── bedrock-agent.yaml
│   │   │   │   └── lambda-functions.yaml
│   │   │   ├── parameters/         # CloudFormation parameter files
│   │   │   │   ├── poc.params.json
│   │   │   │   └── dev.params.json
│   │   │   └── outputs.yaml        # Stack outputs reference
│   │   │
│   │   ├── terraform/              # Terraform for AWS (future)
│   │   │   ├── modules/            # Reusable Terraform modules
│   │   │   │   ├── bedrock/
│   │   │   │   ├── iam/
│   │   │   │   └── vpc/
│   │   │   ├── environments/       # Environment configurations
│   │   │   │   ├── poc/
│   │   │   │   └── dev/
│   │   │   ├── main.tf
│   │   │   ├── variables.tf
│   │   │   └── outputs.tf
│   │   │
│   │   └── scripts/                # AWS-specific deployment scripts
│   │       ├── deploy-cloudformation.ps1
│   │       ├── delete-cloudformation.ps1
│   │       ├── deploy-terraform.ps1
│   │       └── helpers/
│   │           ├── validate-stack.ps1
│   │           └── list-resources.ps1
│   │
│   ├── azure/                      # Azure cloud resources (future)
│   │   ├── bicep/                  # Azure Bicep templates
│   │   │   ├── modules/
│   │   │   ├── main.bicep
│   │   │   └── parameters.bicepparam
│   │   ├── terraform/              # Terraform for Azure
│   │   │   └── ...
│   │   └── scripts/
│   │       └── ...
│   │
│   ├── gcp/                        # GCP cloud resources (future)
│   │   ├── deployment-manager/     # GCP Deployment Manager
│   │   ├── terraform/              # Terraform for GCP
│   │   └── scripts/
│   │
│   └── shared/                     # Shared utilities across clouds
│       ├── scripts/                # Cross-cloud scripts
│       │   ├── setup-environment.ps1
│       │   ├── validate-credentials.ps1
│       │   └── cost-estimator.ps1
│       ├── templates/              # Shared configuration templates
│       │   └── common-tags.json
│       └── policies/               # Reusable policy definitions
│           └── least-privilege.json
│
├── tests/                          # Testing directory
│   ├── infrastructure/             # IaC tests
│   │   ├── cloudformation/
│   │   │   └── test-stack-creation.ps1
│   │   └── terraform/
│   │       └── test-tf-validate.ps1
│   └── integration/                # Integration tests
│       └── test-bedrock-access.ps1
│
├── examples/                       # Usage examples
│   ├── aws/
│   │   ├── bedrock-chat.py
│   │   ├── bedrock-rag.py
│   │   └── deploy-example.ps1
│   └── README.md
│
└── .env.example                    # Example environment variables
```

## Design Principles

### 1. **Separation of Concerns**
- **Cloud Provider Level**: Each cloud provider (AWS, Azure, GCP) is isolated
- **IaC Tool Level**: Each tool (CloudFormation, Terraform, Bicep) has its dedicated structure
- **Functionality Level**: Grouped by service/functionality (foundations, services, modules)

### 2. **Extensibility**
- Adding a new cloud provider: Create `infrastructure/[cloud]/` with standard subdirectories
- Adding a new IaC tool: Create `infrastructure/[cloud]/[tool]/` following the pattern
- Adding new services: Add stack/module under the appropriate tool directory

### 3. **Horizontal Scaling**
```
infrastructure/
├── aws/          # Easy to add
├── azure/        # Easy to add
├── gcp/          # Easy to add
└── shared/       # Reusable across
```

### 4. **Minimal but Complete**
- Only necessary files at each level
- `.gitkeep` files for empty directories to maintain structure
- Parameter files separate from templates for flexibility

## File Naming Conventions

### CloudFormation Templates
- `[service-name].yaml` for individual stacks
- `[service-name].params.json` for parameters
- Grouped by logical layer (foundations/, services/)

### Terraform
- Use standard Terraform naming: `main.tf`, `variables.tf`, `outputs.tf`, `modules/[name]/`
- Environment-specific: `environments/[env-name]/terraform.tfvars`

### Scripts
- Windows PowerShell: `.ps1` extension
- Descriptive names: `deploy-[service].ps1`, `validate-[service].ps1`
- Helper scripts in `helpers/` subdirectory

### Documentation
- Cloud-specific: `[cloud]_strategy.md`
- Changes: `doc/changelog/[date]_[description].md`

## Deployment Workflow

### AWS CloudFormation Example
```powershell
# Deploy foundation
.\infrastructure\aws\scripts\deploy-cloudformation.ps1 -Stack "bedrock-access" -Env "poc"

# Deploy service on top
.\infrastructure\aws\scripts\deploy-cloudformation.ps1 -Stack "bedrock-kb" -Env "poc"

# Single command deletion
.\infrastructure\aws\scripts\delete-cloudformation.ps1 -Env "poc"
```

### Terraform Example (Future)
```powershell
# Initialize and plan
cd .\infrastructure\aws\terraform
terraform init
terraform plan -var-file="environments/poc/terraform.tfvars"

# Apply and destroy
terraform apply -var-file="environments/poc/terraform.tfvars"
terraform destroy -var-file="environments/poc/terraform.tfvars"
```

## Future Considerations

1. **Multi-Cloud Orchestration**: Add top-level orchestration scripts
2. **State Management**: Centralized terraform state location guidelines
3. **CI/CD Integration**: GitHub Actions/GitLab CI pipeline definitions
4. **Cost Tracking**: Tagging strategy and cost estimation scripts
5. **Compliance**: Policy validation and security scanning

## Key Benefits

✓ Modular and organized by cloud provider
✓ Easy to add new cloud providers
✓ Easy to add new IaC tools per provider
✓ Shared utilities reduce duplication
✓ Clear separation for maintenance
✓ Scalable without redesign
✓ Minimal initial footprint
✓ Supports multiple environments (poc, dev, prod)
