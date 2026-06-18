output "config_file" {
  value = local_file.arcticnet_config.filename
}

output "project_name" {
  value = "ArcticNet Research Platform"
}

output "environment" {
  value = "Production"
}
