module "vpc" {
  source = "../../modules/vpc"

  name               = "terraform-aws-modules-lab"
  vpc_cidr           = "10.20.0.0/16"
  availability_zones = ["ap-south-1a", "ap-south-1b"]
  public_subnets     = ["10.20.1.0/24", "10.20.2.0/24"]
  private_subnets    = ["10.20.11.0/24", "10.20.12.0/24"]
  enable_nat_gateway = false

  tags = {
    Environment = "lab"
    ManagedBy   = "Terraform"
  }
}
