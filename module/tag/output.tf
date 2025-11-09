output "tags" {
    value       = "${local.tags}" 
    description = "Normalized Tag Map"
}

output "name" {
  value       = "${local.name}"   
  description = "Normalized name"
}