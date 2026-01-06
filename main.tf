# Create VPC with primary CIDR
resource "alicloud_vpc" "vpc" {
    vpc_name    = var.vpc_name
    cidr_block  = var.vpc_primary_cidr
}

# Add secondary CIDR if provided
resource "alicloud_vpc_ipv4_cidr_block" "secondary" {
    count                = var.vpc_secondary_cidr != "" ? 1 : 0
    vpc_id               = alicloud_vpc.vpc.id
    secondary_cidr_block = var.vpc_secondary_cidr
}

# Create vSwitches dynamically
resource "alicloud_vswitch" "vswitches" {
    for_each        = var.vswitches
    vswitch_name    = each.value.name
    cidr_block      = each.value.cidr
    zone_id         = each.value.zone_id
    vpc_id          = alicloud_vpc.vpc.id
    depends_on      = [alicloud_vpc_ipv4_cidr_block.secondary]
}

# Create route table
resource "alicloud_route_table" "route_table" {
    vpc_id           = alicloud_vpc.vpc.id
    route_table_name = "${var.vpc_name}-route-table"
    associate_type   = "VSwitch"
}

# Attach vSwitches to route table
resource "alicloud_route_table_attachment" "attachments" {
    for_each        = alicloud_vswitch.vswitches
    vswitch_id      = each.value.id
    route_table_id  = alicloud_route_table.route_table.id
}