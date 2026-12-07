# aws-labs

## AWS S3 Static Website Hosting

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
