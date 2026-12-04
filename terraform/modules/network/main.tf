variable "name" {
  type = string
}
variable "cidr" {
  type = string
}
variable "subnets" {
  type = map(object({ cidr = string, az = string }))
}
resource "aws_vpc" "this" {
  cidr_block = var.cidr
  enable_dns_support = true
  enable_dns_hostnames = true
  tags = { Name = var.name, ManagedBy = "Terraform" }
}
resource "aws_subnet" "private" {
  for_each = var.subnets
  vpc_id = aws_vpc.this.id
  cidr_block = each.value.cidr
  availability_zone = each.value.az
  map_public_ip_on_launch = false
  tags = { Name = "${var.name}-${each.key}", Tier = "private" }
}
output "vpc_id" {
  value = aws_vpc.this.id
}
output "subnet_ids" {
  value = { for key, subnet in aws_subnet.private : key => subnet.id }
}
