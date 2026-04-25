variable "aws_region" {
  description = "AWS region where infrastructure will be deployed."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name used for tagging and naming AWS resources."
  type        = string
  default     = "aws-sre-terraform-observability-lab"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "dev"
}

variable "alert_email" {
  description = "Email address that receives CloudWatch/SNS alerts."
  type        = string
}
