# ---------- PUBLIC SUBNET OUTPUTS ----------
output "public_subnet_ids" {
  description = "List of public subnet IDs (Web Tier)"
  value       = aws_subnet.public[*].id
}

output "public_subnet_cidrs" {
  description = "List of public subnet CIDR blocks"
  value       = aws_subnet.public[*].cidr_block
}

# ---------- PRIVATE APP SUBNET OUTPUTS ----------
output "private_app_subnet_ids" {
  description = "List of private subnet IDs (App Tier)"
  value       = aws_subnet.private_app[*].id
}

output "private_app_subnet_cidrs" {
  description = "List of private app subnet CIDR blocks"
  value       = aws_subnet.private_app[*].cidr_block
}

# ---------- PRIVATE DB SUBNET OUTPUTS ----------
output "private_db_subnet_ids" {
  description = "List of private subnet IDs (Database Tier)"
  value       = aws_subnet.private_db[*].id
}

output "private_db_subnet_cidrs" {
  description = "List of private db subnet CIDR blocks"
  value       = aws_subnet.private_db[*].cidr_block
}

# ---------- ALL SUBNET IDS COMBINED ----------
output "all_subnet_ids" {
  description = "List of all subnet IDs"
  value = concat(
    aws_subnet.public[*].id,
    aws_subnet.private_app[*].id,
    aws_subnet.private_db[*].id
  )
}