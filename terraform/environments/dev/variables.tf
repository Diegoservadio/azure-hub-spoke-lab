variable "subscription_id" {
  description = "Azure subscription ID where resources will be deployed"
  type        = string
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "westeurope"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project identifier used in resource naming"
  type        = string
  default     = "hubspoke"
}

variable "tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default = {
    Project    = "AzureHubSpokeLab"
    ManagedBy  = "Terraform"
    Owner      = "DiegoServadio"
    CostCenter = "Learning"
  }
}
