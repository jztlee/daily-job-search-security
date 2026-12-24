terraform {
  required_version = ">= 1.6.0, < 2.0.0"
  required_providers { cloudflare = { source = "cloudflare/cloudflare", version = "~> 4.0" } }
}
variable "zone_id" {
  type    = string
  default = "00000000000000000000000000000000"
}
variable "hostname" {
  type    = string
  default = "example.com"
}
resource "cloudflare_zone_settings_override" "secure_defaults" {
  zone_id = var.zone_id
  settings {
    min_tls_version          = "1.2"
    tls_1_3                  = "on"
    always_use_https         = "on"
    security_level           = "high"
    opportunistic_encryption = "off"
    zero_rtt                 = "off"
    browser_check            = "on"
  }
}
resource "cloudflare_ruleset" "response_headers" {
  zone_id     = var.zone_id
  name        = "example-security-headers"
  description = "Baseline response headers"
  kind        = "zone"
  phase       = "http_response_headers_transform"
  rules {
    action = "rewrite"
    action_parameters {
      headers {
        name      = "Strict-Transport-Security"
        operation = "set"
        value     = "max-age=31536000; includeSubDomains"
      }
      headers {
        name      = "X-Content-Type-Options"
        operation = "set"
        value     = "nosniff"
      }
      headers {
        name      = "Content-Security-Policy"
        operation = "set"
        value     = "default-src 'self'; frame-ancestors 'none'"
      }
    }
    expression  = "true"
    description = "Fallback security headers"
    enabled     = true
  }
}

resource "cloudflare_ruleset" "waf_baseline" {
  zone_id     = var.zone_id
  name        = "example-waf-baseline"
  description = "Managed WAF baseline placeholder"
  kind        = "zone"
  phase       = "http_request_firewall_managed"
  rules {
    action      = "execute"
    expression  = "true"
    description = "Managed WAF ruleset"
    action_parameters { ruleset = "current" }
  }
}

resource "cloudflare_ruleset" "operator_rate_limit" {
  zone_id     = var.zone_id
  name        = "example-operator-rate-limit"
  description = "Rate limit operator routes"
  kind        = "zone"
  phase       = "http_ratelimit"
  rules {
    action      = "block"
    expression  = "starts_with(http.request.uri.path, \"/operator\")"
    description = "Bounded operator route requests"
    ratelimit {
      characteristics     = ["ip.src"]
      period              = 60
      requests_per_period = 60
    }
  }
}
resource "cloudflare_access_application" "operator" {
  zone_id          = var.zone_id
  name             = "Example operator routes"
  domain           = "operator.${var.hostname}"
  session_duration = "1h"
}
resource "cloudflare_access_policy" "operator_allow" {
  application_id = cloudflare_access_application.operator.id
  zone_id        = var.zone_id
  name           = "Example operator group"
  precedence     = 1
  decision       = "allow"
  include {
    email_domain = ["example.com"]
  }
  require {
    login_method = ["okta"]
  }
}
