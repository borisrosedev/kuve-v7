locals {
  network_prefix = "${var.author}-${var.context}"
}

resource "aws_subnet" "borisrose_subnet" {
  vpc_id                  = var.network_vpc_id
  count                   = var.subnets_count
  availability_zone_id    = var.subnet_availability_zones[count.index]
  map_public_ip_on_launch = var.subnet_should_map_public_ip_on_launch
  cidr_block              = cidrsubnet(var.network_vpc_cird_ipv4, 8, count.index)

  tags = {
    Name = "${local.network_prefix}-subnet-${count.index}"
  }
}



resource "aws_route_table_association" "subnet_route_table_association" {
  count          = var.subnets_count
  route_table_id = var.vpc_route_table
  subnet_id      = aws_subnet.borisrose_subnet[count.index].id
}
