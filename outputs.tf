output "url" {
  description = "Open this once the servers pass their health checks (a few minutes)."
  value       = "http://${module.web.dns_name}"
}
