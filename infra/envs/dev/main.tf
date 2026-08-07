module "network" {
  source                                = "../../modules/network"
  network_vpc_cird_ipv4                 = var.network_vpc_cird_ipv4
  network_vpc_id                        = var.network_vpc_id
  subnet_availability_zones             = var.subnet_availability_zones
  subnets_count                         = var.subnets_count
  subnet_should_map_public_ip_on_launch = var.subnet_should_map_public_ip_on_launch
  author                                = var.author
  context                               = var.context
  vpc_route_table                       = var.vpc_route_table
}


module "eks" {
  source                            = "../../modules/eks"
  access_config_authentication_mode = var.access_config_authentication_mode
  author                            = var.author
  cluster_subnet_ids                = module.network.subnet_ids
  env                               = var.env
  sg_ids                            = var.sg_ids
}
