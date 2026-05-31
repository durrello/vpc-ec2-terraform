> **Note:** This standalone repo has been consolidated into [terraform-aws-reference-architecture](https://github.com/durrello/terraform-aws-reference-architecture), which collects these AWS Terraform examples into one progressive, CI-validated reference. This repo is kept for history.

# vpc-ec2-terraform

Minimal Terraform configuration that stands up a VPC (via the community
`terraform-aws-modules/vpc` module) and launches an EC2 instance into its first public subnet.
A focused example of composing a community module with your own resources.

## Architecture

```mermaid
graph TD
    subgraph VPC
        Public[Public subnet] --> EC2[EC2 instance]
        Private[Private subnet]
    end
    EC2 --> NAT[NAT gateway]
```

- VPC with public and private subnets, NAT gateway and VPN gateway enabled.
- A single EC2 instance placed in `public_subnets[0]`.
- Remote state stored in S3 (`backend.tf`).

## What this demonstrates

- Consuming a well-maintained community module and reading its outputs (`module.vpc.public_subnets`)
- Clean variable-driven configuration
- Remote state on S3

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.3
- AWS credentials configured
- An S3 bucket for remote state (see `backend.tf`)

## Usage

```bash
cp terraform.tfvars.example terraform.tfvars   # fill in your values
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Tear down with `terraform destroy`.

## Inputs

| Variable | Description |
|----------|-------------|
| `instance_name` | Name tag for the EC2 instance |
| `instance_type` | EC2 instance type |
| `ami_id` | AMI ID for the instance |
| `vpc_name` | VPC name |
| `vpc_cidr` | VPC CIDR block |
| `availability_zones` | List of AZs |
| `private_subnets` | Private subnet CIDRs |
| `public_subnets` | Public subnet CIDRs |

## Note

This is a learning/reference configuration. For production, add a security group for the instance,
restrict SSH ingress, and pin the VPC module to a specific version.

## License

MIT
