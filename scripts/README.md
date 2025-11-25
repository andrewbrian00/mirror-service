# Deploy flow (Option A) - ECR + EC2 SSH deploy

1. Create AWS IAM user with programmatic access. Grant permissions for ECR (Push/Pull) and optionally EC2 Describe.
2. Add GitHub secrets:
    - AWS_ACCESS_KEY_ID
    - AWS_SECRET_ACCESS_KEY
    - AWS_REGION (e.g. ap-southeast-1)
    - AWS_ACCOUNT_ID (your numeric account id)
    - DEPLOY_SSH_PRIVATE_KEY (contents of private key for EC2 ubuntu user)
    - EC2_HOST (public IP or DNS of your EC2 instance)
3. Run Terraform (optional) to provision EC2 + ECR.
4. On first run, the workflow will build, push image to ECR, then copy the `scripts/ec2-deploy.sh` to the EC2 host and run it. That script will pull the image and run it on port 80 mapped to container port 4004.