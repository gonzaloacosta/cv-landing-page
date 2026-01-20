output "zone_id" {
  description = "Cloudflare Zone ID"
  value       = data.cloudflare_zone.domain.id
}

output "zone_name" {
  description = "Domain name"
  value       = var.domain_name
}

output "nameservers" {
  description = "Cloudflare nameservers for this zone"
  value       = data.cloudflare_zone.domain.name_servers
}

output "dns_records" {
  description = "Created DNS records"
  value = {
    root_a_records    = cloudflare_record.root_a[*].hostname
    root_aaaa_records = cloudflare_record.root_aaaa[*].hostname
    www_cname         = cloudflare_record.www.hostname
  }
}
