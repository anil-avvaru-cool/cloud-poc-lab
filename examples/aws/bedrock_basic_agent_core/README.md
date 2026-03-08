# AWS Bedrock examples
https://github.com/awslabs/amazon-bedrock-agentcore-samples/tree/main

## Run in local

### Run in first terminal
```powershell
python3 my_agent.py
```

### Run in second terminal
```powershell
python3 test_agent.py
```

## AWS Deploy: Create stack basic-agent-demo

```powershell
# Deploy the stack
aws cloudformation create-stack `
  --stack-name basic-agent-demo `
  --template-body file://template.yaml `
  --capabilities CAPABILITY_NAMED_IAM `
  --region us-east-2

# Wait for stack creation
aws cloudformation wait stack-create-complete `
  --stack-name basic-agent-demo `
  --region us-east-2

# Get the Runtime ID
aws cloudformation describe-stacks `
  --stack-name basic-agent-demo `
  --region us-east-2 `
  --query 'Stacks[0].Outputs[?OutputKey==`AgentRuntimeId`].OutputValue' `
  --output text
```

## AWS delete-stack basic-agent-demo
```powershell
aws cloudformation delete-stack `
  --stack-name basic-agent-demo `
  --region us-east-2

# Wait for deletion to complete
aws cloudformation wait stack-delete-complete `
  --stack-name basic-agent-demo `
  --region us-east-2
```