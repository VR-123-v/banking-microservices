output "sns_topic_arn" {
  description = "SNS alert topic ARN"
  value       = aws_sns_topic.alerts.arn
}

output "cloudwatch_dashboard_name" {
  description = "CloudWatch dashboard name"
  value       = aws_cloudwatch_dashboard.this.dashboard_name
}

output "ecs_cpu_alarm_name" {
  value = aws_cloudwatch_metric_alarm.ecs_cpu.alarm_name
}

output "ecs_memory_alarm_name" {
  value = aws_cloudwatch_metric_alarm.ecs_memory.alarm_name
}

output "ecs_running_tasks_alarm_name" {
  value = aws_cloudwatch_metric_alarm.ecs_running_tasks.alarm_name
}

output "alb_healthy_hosts_alarm_name" {
  value = aws_cloudwatch_metric_alarm.alb_healthy_hosts.alarm_name
}