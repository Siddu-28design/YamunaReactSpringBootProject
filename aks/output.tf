output "resource_group_name" {
  description = "Name of the created Resource Group"
  value       = azurerm_resource_group.aks_rg.name
}

output "aks_cluster_name" {
  description = "Name of the AKS cluster"
  value       = azurerm_kubernetes_cluster.aks.name
}

output "kube_config" {
  description = "Kube config to access the cluster"
  value       = azurerm_kubernetes_cluster.aks.kube_config_raw
  sensitive   = true
}

output "ingress_namespace" {
  value = kubernetes_namespace.ingress.metadata[0].name
}

output "ingress_loadbalancer_ip" {
  value = helm_release.nginx_ingress.status
}
