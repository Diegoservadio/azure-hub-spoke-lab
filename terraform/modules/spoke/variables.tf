variable "resource_group_name" {
  description = "Name of the resource group where spoke resources will be deployed"
  type        = string
}

variable "location" {
  description = "Azure region for spoke resources"
  type        = string
}

variable "project_name" {
  description = "Project identifier used in resource naming"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "spoke_name" {
  description = "Spoke identifier (e.g. 'workload', 'prod', 'dev')"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the spoke VNet (must not overlap with hub or other spokes)"
  type        = list(string)
}

variable "subnet_web_cidr" {
  description = "CIDR for the web tier subnet"
  type        = string
}

variable "subnet_app_cidr" {
  description = "CIDR for the application tier subnet"
  type        = string
}

variable "subnet_db_cidr" {
  description = "CIDR for the database tier subnet"
  type        = string
}

variable "tags" {
  description = "Tags applied to all spoke resources"
  type        = map(string)
  default     = {}
}

variable "bastion_subnet_cidr" {
  description = "CIDR of the AzureBastionSubnet in the hub (used for NSG rules to allow management traffic)"
  type        = string
  default     = "10.0.1.0/26"
}

variable "app_listen_port" {
  description = "TCP port the application tier listens on"
  type        = number
  default     = 8080
}

variable "db_listen_port" {
  description = "TCP port the database tier listens on (5432 for PostgreSQL, 1433 for SQL Server)"
  type        = number
  default     = 5432
}
