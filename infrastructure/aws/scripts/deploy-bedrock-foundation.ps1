# Deploy Bedrock Foundation Stack
# This script deploys the AWS Bedrock POC foundation including IAM role for Bedrock access

param(
    [string]$EnvironmentName = "poc-bedrock",
    [string]$StackName = "poc-bedrock-foundation",
    [string]$TemplateFile = "infrastructure/aws/cloudformation/foundations/bedrock-foundation.yaml"
)

Write-Host "Deploying Bedrock Foundation Stack..." -ForegroundColor Green
Write-Host "Environment Name: $EnvironmentName" -ForegroundColor Yellow
Write-Host "Stack Name: $StackName" -ForegroundColor Yellow
Write-Host "Template File: $TemplateFile" -ForegroundColor Yellow

# Check if AWS CLI is configured
try {
    $account = aws sts get-caller-identity --query Account --output text 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "AWS CLI not configured or credentials invalid"
    }
    Write-Host "AWS Account: $account" -ForegroundColor Green
} catch {
    Write-Error "AWS CLI is not configured. Please run 'aws configure' first."
    exit 1
}

# Deploy the stack
aws cloudformation deploy `
    --template-file $TemplateFile `
    --stack-name $StackName `
    --parameter-overrides EnvironmentName=$EnvironmentName `
    --capabilities CAPABILITY_NAMED_IAM

if ($LASTEXITCODE -eq 0) {
    Write-Host "Bedrock Foundation Stack deployed successfully!" -ForegroundColor Green

    # Get outputs
    $outputs = aws cloudformation describe-stacks --stack-name $StackName --query 'Stacks[0].Outputs' --output json | ConvertFrom-Json
    foreach ($output in $outputs) {
        Write-Host "$($output.Description): $($output.OutputValue)" -ForegroundColor Cyan
    }

    Write-Host "`nNote: Model access for Bedrock needs to be enabled manually in the AWS Console." -ForegroundColor Yellow
    Write-Host "Go to AWS Bedrock console > Model access > Enable desired models (e.g., Titan)" -ForegroundColor Yellow
} else {
    Write-Error "Failed to deploy Bedrock Foundation Stack"
    exit 1
}