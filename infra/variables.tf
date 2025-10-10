######################################################
# Terraform Input Variables for AKS Infrastructure
# Compatible with azurerm >= 3.100
######################################################

# ---------------------------
# General Configuration
# ---------------------------

variable "location" {
  description = "Azure region to deploy resources"
  type        = string
  default     = "eastus"
}

variable "rg_name" {
  description = "Name of the resource group"
  type        = string
  default     = "rg-aks-demo"
}

# ---------------------------
# Networking Configuration
# ---------------------------

variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
  default     = "vnet-aks-demo"
}

variable "vnet_cidr" {
  description = "Address space for the Virtual Network"
  type        = string
  default     = "10.21.0.0/16"
}

variable "aks_subnet_name" {
  description = "Subnet name for AKS nodes"
  type        = string
  default     = "snet-aks"
}

variable "aks_subnet_cidr" {
  description = "CIDR block for AKS subnet"
  type        = string
  default     = "10.21.1.0/24"
}

# ---------------------------
# AKS Cluster Configuration
# ---------------------------

variable "aks_name" {
  description = "AKS cluster name"
  type        = string
  default     = "aks-demo"
}

variable "kubernetes_version" {
  description = "Version of Kubernetes to deploy"
  type        = string
  default     = "1.18.102"
}

variable "node_vm_size" {
  description = "VM size for AKS worker nodes"
  type        = string
  default     = "Standard_DS3_v2"
}

variable "node_count" {
  description = "Initial number of nodes in the default node pool"
  type        = number
  default     = 2
}

variable "node_min_count" {
  description = "Minimum node count for autoscaler"
  type        = number
  default     = 2
}

variable "node_max_count" {
  description = "Maximum node count for autoscaler"
  type        = number
  default     = 5
}

# ---------------------------
# SSH Configuration
# ---------------------------

# Option 1 (recommended): Automatically read your local SSH public key
#   ssh_key { key_data = file("~/.ssh/id_rsa.pub") } in aks.tf
# Option 2 (simple): Use the string below

variable "ssh_public_key" {
  description = "SSH public key data for AKS Linux nodes"
  type        = string
  default     = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDemoReplaceWithYourKey"
}

# ---------------------------
# Azure AD Admin
# ---------------------------

variable "admin_upn" {
  description = "Azure AD user UPN to assign as AKS admin"
  type        = string
  default     = "manikandaprabhuarumugam@gmail.com"
}

# ---------------------------
# ACR (Azure Container Registry)
# ---------------------------

variable "acr_name" {
  description = "Azure Container Registry name (must be globally unique)"
  type        = string
  default     = "acrdemoaks1234"
}

variable "acr_sku" {
  description = "SKU for ACR (Basic, Standard, Premium)"
  type        = string
  default     = "Basic"
}

# ---------------------------
# Key Vault (optional)
# ---------------------------

variable "kv_name" {
  description = "Azure Key Vault name"
  type        = string
  default     = "kv-demo-aks-12345"
}

# ---------------------------
# Tags
# ---------------------------

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default = {
    environment = "prod"
    project     = "aks-demo"
    owner       = "manikandaprabhuarumugam"
  }
}
