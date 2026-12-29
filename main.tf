module "network" {
  source   = "./modules/network"
  name     = var.name
  vpc_cidr = var.vpc_cidr
}

module "web" {
  source         = "./modules/web"
  name           = var.name
  vpc_id         = module.network.vpc_id
  public_subnets = module.network.public_subnets
  instance_type  = var.instance_type
  min_size       = var.web_servers.min
  max_size       = var.web_servers.max
}

module "database" {
  source          = "./modules/database"
  name            = var.name
  vpc_id          = module.network.vpc_id
  private_subnets = module.network.private_subnets
  client_sg       = module.web.server_sg
}
