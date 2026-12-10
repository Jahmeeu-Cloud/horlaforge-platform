# ---------------------------------------------------------
# HorlaForge Shared Networking
# ---------------------------------------------------------

module "networking" {
  source = "../../modules/networking"

  name     = "horlaforge"
  vpc_cidr = "10.0.0.0/16"

  availability_zone_ids = [
    "use1-az1",
    "use1-az2"
  ]

  public_subnet_cidrs = [
    "10.0.0.0/24",
    "10.0.32.0/24"
  ]

  private_subnet_cidrs = [
    "10.0.16.0/20",
    "10.0.48.0/20"
  ]

  tags = {
    Environment = "shared"
  }
}
