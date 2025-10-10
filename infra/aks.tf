############################################################
# AKS Cluster (AzureRM v4.x+ Compatible)
############################################################

resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_name
  location            = var.location
  resource_group_name = var.rg_name
  dns_prefix          = "${var.aks_name}-dns"
  # kubernetes_version  = var.kubernetes_version
  kubernetes_version  = "1.33.3"
  # sku_tier            = "Premium"

  ##########################################################
  # Identity
  ##########################################################
  identity {
    type = "SystemAssigned"
  }

  ##########################################################
  # Default Node Pool
  ##########################################################
  default_node_pool {
    name                 = "sys"
    vm_size              = "Standard_DS3_v2"
    node_count           = 2
    min_count            = 2
    max_count            = 5
    os_disk_size_gb      = 128
    vnet_subnet_id       = azurerm_subnet.aks.id
    type                 = "VirtualMachineScaleSets"
    auto_scaling_enabled = true
  }

  ##########################################################
  # Networking
  ##########################################################
  network_profile {
    network_plugin    = "azure"
    network_policy    = "calico"
    service_cidr      = "10.21.0.0/16"
    dns_service_ip    = "10.21.0.10"
    outbound_type     = "loadBalancer"
    load_balancer_sku = "standard"
  }

  ##########################################################
  # RBAC + AAD + Workload Identity
  ##########################################################
  role_based_access_control_enabled = true
  oidc_issuer_enabled               = true
  workload_identity_enabled         = true

  azure_active_directory_role_based_access_control {
    tenant_id              = data.azurerm_client_config.current.tenant_id
    admin_group_object_ids = [] # Optional: add your AAD group IDs for cluster admin
    azure_rbac_enabled     = true
  }


  ##########################################################
  # API Server Access Control
  ##########################################################
  api_server_access_profile {
    authorized_ip_ranges = [] # Optional: restrict API server access
  }

  ##########################################################
  # Linux Profile (SSH Access)
  ##########################################################
  linux_profile {
    admin_username = "azureuser"

    ssh_key {
      key_data = var.ssh_public_key
    }
  }

  ##########################################################
  # Tags
  ##########################################################
  tags = var.tags
}

############################################################
# Role Assignments
############################################################

# Allow AKS kubelet to pull images from ACR
resource "azurerm_role_assignment" "acr_pull" {
  scope                = azurerm_container_registry.acr.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
}

# Lookup the Azure AD admin user
# data "azuread_user" "admin" {
#  user_principal_name = "manikandaprabhuarumugamgmai.onmicrosoft.com"
# }

# Grant AKS RBAC Cluster Admin role to that AAD user
resource "azurerm_role_assignment" "aks_admin" {
  scope                = azurerm_kubernetes_cluster.aks.id
  role_definition_name = "Azure Kubernetes Service RBAC Cluster Admin"
  principal_id         = data.azurerm_client_config.current.object_id
}
