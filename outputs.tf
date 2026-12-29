output "url" {
  description = "Open this once the servers pass their health checks (a few minutes)."
  value       = "http://${module.web.dns_name}"
}

output "database_host" {
  value = module.database.host
}

output "database_secret_arn" {
  description = "Where AWS keeps the generated database password."
  value       = module.database.secret_arn
}
