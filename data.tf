# To minimize code complexity in vpc.tf file, we fetch data here and use it there.

# to fetch the availability zones information of the region. Required to create subnets in different availability zones for high availability.
data "aws_availability_zones" "available" {
  state = "available"
}

# To add peering connection route in default vpc main route table.
# to fetch the default vpc information for peering connection (CIDR block). 
data "aws_vpc" "default" { 
  default = true
}
# to fetch the main route table information of default vpc.
data "aws_route_table" "main" {
  vpc_id = data.aws_vpc.default.id
  filter {
    name   = "association.main"
    values = ["true"]
  }
}