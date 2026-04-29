variable "resource_group_name" {
  description = "Name of the resource group where hub resources will be deployed"
  type        = string
}

variable "location" {
  description = "Azure region for hub resources"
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

variable "vnet_address_space" {
  description = "Address space for the hub VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "tags" {
  description = "Tags applied to all hub resources"
  type        = map(string)
  default     = {}
}
