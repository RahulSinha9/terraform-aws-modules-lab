# Terraform AWS Modules Lab

Reusable Terraform modules for common AWS infrastructure patterns. This repository starts with a VPC module and a deployable example.

## Layout

- modules/vpc: reusable VPC networking module
- examples/vpc: example configuration that calls the local module
- .github/workflows/terraform.yml: formatting and validation checks

## Requirements

- Terraform >= 1.5
- AWS provider ~> 5.0
- AWS credentials configured using the standard AWS credential chain

## Run the VPC example

From the repository root:

1. Change directory to examples/vpc.
2. Copy terraform.tfvars.example to terraform.tfvars and adjust aws_region if needed.
3. Run terraform init.
4. Run terraform fmt -check -recursive from the repository root.
5. Run terraform validate in examples/vpc.
6. Review terraform plan carefully before applying.
7. Run terraform apply only after confirming the target AWS account, region, and planned resources.

The example provisions billable AWS resources. NAT gateway creation is disabled by default because NAT gateways incur hourly and data-processing charges. Enable it only when private subnet internet egress is required.

## VPC module inputs

| Input | Description | Default |
|---|---|---|
| name | Resource name prefix | required |
| vpc_cidr | VPC IPv4 CIDR | required |
| availability_zones | Availability zones | required |
| public_subnets | Public subnet CIDRs | required |
| private_subnets | Private subnet CIDRs | required |
| enable_nat_gateway | Create one NAT gateway | false |
| tags | Common resource tags | {} |

The public and private subnet lists must each contain one CIDR per availability zone. When NAT is enabled, one NAT gateway is created in the first public subnet and used by all private route tables.

## Safety

Never commit credentials, terraform.tfvars, Terraform state, or plan files. Always inspect plans before applying. This is a learning lab and is not presented as a production-certified network baseline.
