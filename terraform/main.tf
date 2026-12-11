terraform {
  required_version = ">= 1.9.0"
  backend "kubernetes" {
    secret_suffix = "fastapi-state"
    config_path   = "~/.kube/config"
  }
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.33"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "xkawtar-dev/api-rm2-thpm-p1-openshiftapps-com:6443/xkawtar"
  insecure       = true
}

variable "namespace_name" {
  description = "Existing OpenShift Developer Sandbox namespace"
  type        = string
  default     = "xkawtar-dev"
}

resource "kubernetes_config_map" "app_config" {
  metadata {
    name      = "fastapi-config"
    namespace = var.namespace_name
  }
  data = {
    APP_NAME    = "fastapi-asterX04"
    ENVIRONMENT = "production"
  }
}