

variable "vpc_name" {
    type        = string
    description = "Name of the VPC"
}

variable "vpc_primary_cidr" {
    type        = string
    description = "Primary CIDR block for VPC"
}

variable "vpc_secondary_cidr" {
    type        = string
    description = "Secondary CIDR block for VPC"
    default     = ""
}

variable "vswitches" {
    type = map(object({
        name    = string
        cidr    = string
        zone_id = string
    }))
    description = "Map of vSwitches to create"
}