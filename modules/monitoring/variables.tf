variable "project_name" {
  description = "Project name used for resource naming."
  type        = string
}

variable "environment" {
  description = "Environment name used for tagging."
  type        = string
}

variable "alert_email" {
  description = "Email address that receives SNS alert notifications."
  type        = string
}

variable "autoscaling_group_name" {
  description = "Auto Scaling Group name."
  type        = string
}

variable "load_balancer_arn_suffix" {
  description = "ALB ARN suffix for CloudWatch dimensions."
  type        = string
}

variable "target_group_arn_suffix" {
  description = "Target Group ARN suffix for CloudWatch dimensions."
  type        = string
}
