variable "cloudflare_api_token" {
  description = "Cloudflare API Token"
  type        = string
  sensitive   = true
}

variable "domain_name" {
  description = "Domain name (e.g., gonzaloacosta.me)"
  type        = string
  default     = "gonzaloacosta.me"
}

variable "github_username" {
  description = "GitHub username for GitHub Pages CNAME"
  type        = string
  default     = "gonzaloacosta.github.io"
}

variable "github_pages_ips" {
  description = "GitHub Pages IPv4 addresses"
  type        = list(string)
  default = [
    "185.199.108.153",
    "185.199.109.153",
    "185.199.110.153",
    "185.199.111.153"
  ]
}

variable "github_pages_ipv6" {
  description = "GitHub Pages IPv6 addresses"
  type        = list(string)
  default = [
    "2606:50c0:8000::153",
    "2606:50c0:8001::153",
    "2606:50c0:8002::153",
    "2606:50c0:8003::153"
  ]
}
