# AWS ECS Web Application with Terraform

A portfolio project describing a containerized Node.js web application packaged with Docker and deployed to Amazon ECS, with Amazon ECR and Terraform modules.

## Architecture at a glance

1. The sample application is in `my-webapp/`.
2. Docker packages the application.
3. Amazon ECR stores the image.
4. Terraform configuration in the repository describes the AWS resources for ECS and ECR.

The repository includes Terraform configuration, module directories, a Dockerfile, and screenshots documenting the learning workflow. Consult the current configuration files as the source of truth for resource names, variables, and outputs.

## Prerequisites

- Terraform, Docker, and AWS CLI.
- An AWS account and a least-privilege AWS profile with the permissions needed for the resources in the plan.
- A configured region and required variables.

## Local application

```bash
cd my-webapp
npm install
node app.js
```

## Terraform workflow

From the repository root:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
```

Review the plan before applying. ECS, networking, and related AWS resources can incur charges. When finished, inspect the destroy plan and remove only resources created for this project.

## Security

Do not commit credentials, access keys, Terraform state, or populated secret files. Use an AWS profile or environment-based credentials.

## Project context

This is a hands-on portfolio project. It should not be read as a commercial or production deployment claim.
