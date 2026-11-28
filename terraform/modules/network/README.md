# AWS Network Module

This module creates Phase 1 of the Book Review AWS network:

- A `10.0.0.0/16` VPC
- Two public web subnets:
  - `10.0.1.0/24`
  - `10.0.2.0/24`
- Two private application subnets:
  - `10.0.11.0/24`
  - `10.0.12.0/24`
- Two private database subnets:
  - `10.0.21.0/24`
  - `10.0.22.0/24`
- An Internet Gateway
- One NAT Gateway in the first public subnet/AZ when enabled
- Separate database route tables with no internet route

The module disables public IP assignment on every subnet. It is intended to be
consumed by later security, load-balancing, database, and compute modules.

## Root configuration

The `terraform/` directory is the root module and calls this module from
`main.tf`. Set the required `aws_region`, `project_name`, and `environment`
inputs, for example in `terraform.tfvars`:

```hcl
aws_region   = "us-east-1"
project_name = "book-review"
environment  = "dev"
```

From the `terraform/` directory, initialize and validate the configuration
before planning:

```sh
terraform init
terraform validate
terraform plan
```

The root `output.tf` re-exports the network module's VPC, subnet, gateway, and
route table outputs.

The module also exports the VPC CIDR and each tier's subnet CIDRs so dependent
modules can scope internal security rules to the relevant network ranges.
