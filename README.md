# AWS SRE Terraform Observability Lab

This project demonstrates how to provision a reliable and observable AWS web service using Terraform.

It is designed as a portfolio project for a Site Reliability Engineer role. The goal is to show practical hands-on knowledge of:

- Terraform infrastructure as code
- AWS networking
- Application Load Balancing
- EC2 Auto Scaling
- Multi-AZ availability
- CloudWatch monitoring
- SNS alerting
- Modular infrastructure design

## Architecture

```text
User
  |
  v
Application Load Balancer
  |
  v
Target Group
  |
  v
Auto Scaling Group
  |
  v
EC2 instances running Apache HTTP Server
```

## AWS Resources Created

- VPC
- Internet Gateway
- Public subnets across 2 Availability Zones
- Public route table
- Application Load Balancer
- Load Balancer Target Group
- HTTP Listener
- EC2 Launch Template
- Auto Scaling Group
- Security Groups
- CloudWatch CPU Alarm
- CloudWatch Unhealthy Target Alarm
- SNS Topic
- SNS Email Subscription

## Why This Matters for SRE

Site Reliability Engineering is not just about deploying infrastructure. It is about operating reliable systems.

This project demonstrates:

1. **Reliability**
   - EC2 instances run inside an Auto Scaling Group.
   - The service is distributed across multiple Availability Zones.

2. **Observability**
   - CloudWatch alarms monitor CPU pressure and unhealthy targets.
   - SNS sends notifications when alarms fire.

3. **Infrastructure as Code**
   - Terraform provisions repeatable infrastructure.
   - The code is organized into reusable modules.

4. **Security**
   - EC2 instances only allow HTTP traffic from the Application Load Balancer security group.
   - The ALB is the only public entry point.

5. **Operational Readiness**
   - Instance refresh is enabled for rolling updates.
   - Health checks determine whether instances should receive traffic.

## Prerequisites

Install:

- Terraform
- AWS CLI
- Git

Configure AWS credentials:

```bash
aws configure
```

Confirm identity:

```bash
aws sts get-caller-identity
```

## Setup

Copy the example variables file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit:

```bash
alert_email = "your-email@example.com"
```

## Deploy

Initialize Terraform:

```bash
terraform init
```

Format code:

```bash
terraform fmt -recursive
```

Validate configuration:

```bash
terraform validate
```

Preview changes:

```bash
terraform plan
```

Apply:

```bash
terraform apply
```

After deployment, Terraform outputs the application URL.

## Important SNS Step

AWS will send a confirmation email to the `alert_email` address.

You must click **Confirm subscription** before CloudWatch can send alert notifications to your email.

## Destroy

To avoid AWS charges:

```bash
terraform destroy
```

## Interview Explanation

I built this project to demonstrate practical SRE infrastructure skills using Terraform and AWS.

The system provisions a highly available web service behind an Application Load Balancer, runs EC2 instances in an Auto Scaling Group, and includes CloudWatch alarms with SNS notifications. I structured the code into modules for networking, compute, and monitoring to mirror how production infrastructure is usually organized.

This project shows that I understand not only how to deploy infrastructure, but also how to think about reliability, observability, security boundaries, and operational readiness.

## Future Improvements

- Add private subnets and NAT Gateway
- Add HTTPS using ACM
- Add Route 53 DNS
- Add Terraform remote state with S3 and DynamoDB locking
- Add GitHub Actions for `terraform fmt`, `validate`, and `plan`
- Add CloudWatch dashboard
- Add AWS Systems Manager Session Manager instead of SSH
