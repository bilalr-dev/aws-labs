# aws-labs

## Lab 1 - AWS S3 Static Website Hosting

## Project Overview
Deployed a static page using S3, first through the AWS Console and then using CLI.

## AWS Services
- Amazon S3
- AWS IAM
- AWS CLI

## Architecture
Local Website -> AWS CLI -> Amazon S3 -> Website Endpoint

## Implementation
1. Created an S3 bucket.
2. Uploaded HTML and CSS files.
3. Enabled static website hosting.
4. Configured bucket permissions.
5. Created a dedicated IAM user for CLI access.
6. Configured an AWS CLI profile.
7. Uploaded website files using `aws s3 sync`.
8. Configured website hosting using `aws s3 website`.

## AWS CLI Commands

```bash
aws s3 ls --profile personal

aws s3 sync . s3://BUCKET-NAME --profile personal

aws s3 website s3://BUCKET-NAME/ \
  --index-document index.html \
  --error-document index.html \
  --profile personal

aws s3api get-bucket-website \
  --bucket BUCKET-NAME \
  --profile personal
```

## Verification
- Website successfully deployed.
- HTTP response: 200 OK.
- HTML and CSS files accessible.

## Security
- Dedicated IAM identity for CLI access.
- No AWS credentials stored in GitHub.
- Public read access used for this demonstration only.

## What I Learned
- S3 bucket management.
- Static website hosting.
- IAM permissions.
- AWS CLI authentication and profiles.
- Uploading files with AWS CLI.


## Lab 2 - AWS EC2 Linux Web Server

## Project Overview
Deployed a Linux web server on Amazon EC2 using AWS CLI and automated Apache installation through EC2 User Data.

## AWS Services
- Amazon EC2
- Amazon VPC
- Security Groups
- IAM

## Technologies
- Amazon Linux 2023
- Apache HTTP Server
- AWS CLI
- Bash

## Implementation
1. Discovered the default VPC and subnet.
2. Created an EC2 Security Group.
3. Configured HTTP and restricted SSH access.
4. Created an EC2 key pair.
5. Created an Amazon Linux 2023 instance.
6. Used EC2 User Data to install Apache.
7. Deployed a custom HTML webpage.
8. Verified the deployment using curl.

## Verification
- EC2 instance successfully launched.
- Apache HTTP Server running.
- HTTP response: 200 OK.
- Custom HTML page successfully served.

## Security
- SSH restricted to my public IP.
- HTTP publicly accessible.
- Private SSH key excluded from GitHub.
- IAM permissions managed through dedicated policies.

## What I Learned
- EC2 instance provisioning.
- Linux server administration.
- Security Group configuration.
- IAM permissions.
- SSH key management.
- Automated deployments using User Data.
