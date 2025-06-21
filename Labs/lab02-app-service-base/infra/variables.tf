variable "location" {
  description = "Azure region to deploy resources"
  type        = string
  default     = "eastus"
}

variable "node_version" {
  description = "Node.js version for the web app"
  type        = string
  default     = "16-lts"
}

variable "repo_url" {
  description = "GitHub repository URL for source deployment"
  type        = string
  default     = "https://github.com/Azure-Samples/nodejs-docs-hello-world"
}
