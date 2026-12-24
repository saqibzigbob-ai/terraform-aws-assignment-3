
# Assignment No. 3 – Terraform Practice

## Project Overview

This project demonstrates Infrastructure as Code (IaC)
using Terraform to provision AWS resources.

## AWS Configuration

- Cloud Provider: Amazon Web Services
- AWS Region: Asia Pacific (Sydney)
- Region Code: ap-southeast-2
- Tool: Terraform
- Execution Environment: AWS CloudShell

## AWS Resources Created

### 1. Amazon EC2
- Instance Type: t3.micro
- Operating System: Amazon Linux 2023
- Name: assignment3-ec2

### 2. Amazon RDS
- Database Engine: MySQL
- Instance Class: db.t3.micro
- Database Name: assignmentdb
- Identifier: assignment3-mysql

### 3. Amazon S3
- Bucket Name: terraform-assignment3
  (Account-specific bucket name)

### 4. Security Groups
- EC2 Security Group
- RDS Security Group
- MySQL port 3306 access restricted to EC2
  Security Group

## Terraform Commands Used

1. terraform init
2. terraform fmt
3. terraform validate
4. terraform plan
5. terraform apply
6. terraform output
7. terraform state list

## Project Structure

terraform-aws-assignment-3/
|
|-- main.tf
|-- variables.tf
|-- .gitignore
|-- README.md
|
|-- screenshots/
    |-- 01-terraform-init.png
    |-- 02-terraform-validate.png
    |-- 03-terraform-plan.png
    |-- 04-terraform-apply.png
    |-- 05-terraform-outputs.png
    |-- 06-terraform-state.png
    |-- 07-ec2-running.png
    |-- 08-rds-available.png
    |-- 09-s3-bucket.png

## Verification

All three main AWS resources were provisioned
using Terraform and verified through AWS Console.

## Submission

This is a public GitHub repository created for
Assignment No. 3 - Terraform Practice.
