output "application_url" {
  description = "Public URL of the Application Load Balancer."
  value       = "http://${module.compute.load_balancer_dns_name}"
}

output "autoscaling_group_name" {
  description = "Auto Scaling Group name."
  value       = module.compute.autoscaling_group_name
}

output "sns_topic_arn" {
  description = "SNS topic used for alert notifications."
  value       = module.monitoring.sns_topic_arn
}
