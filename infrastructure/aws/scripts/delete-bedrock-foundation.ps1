# Delete Bedrock Foundation Stack
# This script deletes the AWS Bedrock POC foundation stack

param(
    [string]$StackName = "poc-bedrock-foundation"
)

Write-Host "Deleting Bedrock Foundation Stack: $StackName" -ForegroundColor Yellow

# Confirm deletion
$confirmation = Read-Host "Are you sure you want to delete the stack '$StackName'? This will remove all associated resources. (y/N)"
if ($confirmation -ne 'y' -and $confirmation -ne 'Y') {
    Write-Host "Deletion cancelled." -ForegroundColor Green
    exit 0
}

# Delete the stack
aws cloudformation delete-stack --stack-name $StackName

if ($LASTEXITCODE -eq 0) {
    Write-Host "Bedrock Foundation Stack deletion initiated successfully!" -ForegroundColor Green
    Write-Host "Monitor the deletion progress in AWS CloudFormation console." -ForegroundColor Yellow
} else {
    Write-Error "Failed to initiate Bedrock Foundation Stack deletion"
    exit 1
}