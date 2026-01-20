terraform {
  required_version = ">= 1.0"

  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
}

provider "cloudflare" {
  api_token = var.cloudflare_api_token
}

# Get zone information
data "cloudflare_zone" "domain" {
  name = var.domain_name
}

# A records pointing to GitHub Pages
resource "cloudflare_record" "root_a" {
  count = length(var.github_pages_ips)

  zone_id = data.cloudflare_zone.domain.id
  name    = "@"
  value   = var.github_pages_ips[count.index]
  type    = "A"
  ttl     = 1 # Auto (Cloudflare proxy)
  proxied = true
}

# AAAA records for IPv6
resource "cloudflare_record" "root_aaaa" {
  count = length(var.github_pages_ipv6)

  zone_id = data.cloudflare_zone.domain.id
  name    = "@"
  value   = var.github_pages_ipv6[count.index]
  type    = "AAAA"
  ttl     = 1 # Auto (Cloudflare proxy)
  proxied = true
}

# WWW CNAME record
resource "cloudflare_record" "www" {
  zone_id = data.cloudflare_zone.domain.id
  name    = "www"
  value   = var.github_username
  type    = "CNAME"
  ttl     = 1 # Auto (Cloudflare proxy)
  proxied = true
}

# SSL/TLS Settings
resource "cloudflare_zone_settings_override" "domain_settings" {
  zone_id = data.cloudflare_zone.domain.id

  settings {
    # SSL
    ssl                      = "full"
    always_use_https         = "on"
    automatic_https_rewrites = "on"
    min_tls_version          = "1.2"
    tls_1_3                  = "on"

    # Security
    security_level           = "medium"
    browser_check            = "on"
    challenge_ttl            = 1800

    # Performance
    brotli                   = "on"
    minify {
      css  = "on"
      js   = "on"
      html = "on"
    }

    # HTTP/3
    http3                    = "on"

    # IPv6
    ipv6                     = "on"

    # Always Online
    always_online            = "on"
  }
}

# Page Rules for redirects and caching
resource "cloudflare_page_rule" "www_redirect" {
  zone_id = data.cloudflare_zone.domain.id
  target  = "www.${var.domain_name}/*"
  priority = 1

  actions {
    forwarding_url {
      url         = "https://${var.domain_name}/$1"
      status_code = 301
    }
  }
}

resource "cloudflare_page_rule" "cache_everything" {
  zone_id = data.cloudflare_zone.domain.id
  target  = "${var.domain_name}/*"
  priority = 2

  actions {
    cache_level         = "cache_everything"
    edge_cache_ttl      = 7200
    browser_cache_ttl   = 1800
  }
}

# Security Headers
resource "cloudflare_ruleset" "transform_headers" {
  zone_id     = data.cloudflare_zone.domain.id
  name        = "Security Headers"
  description = "Add security headers to responses"
  kind        = "zone"
  phase       = "http_response_headers_transform"

  rules {
    action = "rewrite"
    action_parameters {
      headers {
        name      = "X-Content-Type-Options"
        operation = "set"
        value     = "nosniff"
      }
      headers {
        name      = "X-Frame-Options"
        operation = "set"
        value     = "SAMEORIGIN"
      }
      headers {
        name      = "X-XSS-Protection"
        operation = "set"
        value     = "1; mode=block"
      }
      headers {
        name      = "Referrer-Policy"
        operation = "set"
        value     = "strict-origin-when-cross-origin"
      }
      headers {
        name      = "Permissions-Policy"
        operation = "set"
        value     = "geolocation=(), microphone=(), camera=()"
      }
    }
    expression  = "true"
    description = "Add security headers to all responses"
    enabled     = true
  }
}
