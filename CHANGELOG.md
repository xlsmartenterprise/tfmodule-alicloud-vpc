# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-01-06

### Added
- Initial release of Alibaba Cloud VPC Terraform module
- VPC creation with configurable primary CIDR block
- Optional secondary CIDR block support
- Dynamic vSwitch creation using `for_each` with map objects
- Automatic route table creation and management
- Route table attachment to all created vSwitches
- Comprehensive outputs including VPC ID, route table ID, and vSwitch information
- Support for multi-zone vSwitch deployment