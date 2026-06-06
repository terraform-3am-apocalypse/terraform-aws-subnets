output "public_subnet_ids" {
  description = "Map of public subnet name to ID"
  value = {
    for name, subnet in aws_subnet.public :
    name => subnet.id
  }
}

output "private_subnet_ids" {
  description = "Map of private subnet name to ID"
  value = {
    for name, subnet in aws_subnet.private :
    name => subnet.id
  }
}

output "all_subnet_ids" {
  description = "All subnet IDs combined"
  value = concat(
    values({ for name, subnet in aws_subnet.public : name => subnet.id }),
    values({ for name, subnet in aws_subnet.private : name => subnet.id })
  )
}