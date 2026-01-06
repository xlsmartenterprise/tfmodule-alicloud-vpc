# tfmodule-alicloud-vpc

A Terraform module for creating and managing Alibaba Cloud VPC (Virtual Private Cloud) infrastructure with support for primary and secondary CIDR blocks, multiple vSwitches, and route table management.

## Features

- Creates VPC with configurable primary CIDR block
- Optional secondary CIDR block support
- Dynamic vSwitch creation across multiple availability zones
- Automatic route table creation and association
- Flexible vSwitch configuration using map objects

## Usage

### Basic Example
```hcl
module "vpc" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-vpc"

  vpc_name         = "my-vpc"
  vpc_primary_cidr = "10.0.0.0/16"

  vswitches = {
    web = {
      name    = "web-vswitch"
      cidr    = "10.0.1.0/24"
      zone_id = "ap-southeast-5a"
    }
    app = {
      name    = "app-vswitch"
      cidr    = "10.0.2.0/24"
      zone_id = "ap-southeast-5b"
    }
  }
}
```

### Example with Secondary CIDR
```hcl
module "vpc" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-vpc"

  vpc_name           = "production-vpc"
  vpc_primary_cidr   = "10.0.0.0/16"
  vpc_secondary_cidr = "172.16.0.0/16"

  vswitches = {
    public = {
      name    = "public-vswitch"
      cidr    = "10.0.1.0/24"
      zone_id = "ap-southeast-5a"
    }
    private = {
      name    = "private-vswitch"
      cidr    = "10.0.2.0/24"
      zone_id = "ap-southeast-5a"
    }
    database = {
      name    = "database-vswitch"
      cidr    = "172.16.1.0/24"
      zone_id = "ap-southeast-5b"
    }
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| vpc_name | Name of the VPC | `string` | n/a | yes |
| vpc_primary_cidr | Primary CIDR block for VPC | `string` | n/a | yes |
| vpc_secondary_cidr | Secondary CIDR block for VPC | `string` | `""` | no |
| vswitches | Map of vSwitches to create | `map(object({name=string, cidr=string, zone_id=string}))` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | The ID of the VPC |
| route_table_id | The ID of the route table |
| vswitch_ids | Map of vSwitch keys to their IDs |
| vswitches | Complete vSwitch resource objects |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| alicloud | >= 1.260.1, < 2.0.0 |

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.