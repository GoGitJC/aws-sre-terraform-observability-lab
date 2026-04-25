output "sns_topic_arn" {
  description = "SNS topic ARN for alerting."
  value       = aws_sns_topic.alerts.arn
}
