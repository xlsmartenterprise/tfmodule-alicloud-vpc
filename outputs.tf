output "vpc_id" {
  value = alicloud_vpc.vpc.id
}

output "route_table_id" {
  value = alicloud_route_table.route_table.id
}

output "vswitch_ids" {
  value = {
    for k, v in alicloud_vswitch.vswitches : k => v.id
  }
}

output "vswitches" {
  value = alicloud_vswitch.vswitches
}