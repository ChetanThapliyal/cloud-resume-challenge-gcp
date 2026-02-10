# Reserve a global static external IP address
resource "google_compute_global_address" "website_ip" {
  name = "website-lb-ip"
}

# Create a managed SSL certificate
resource "google_compute_managed_ssl_certificate" "website_cert" {
  name = "website-cert"

  managed {
    domains = [var.domain_name]
  }
}

# Create a backend bucket with Cloud CDN enabled
resource "google_compute_backend_bucket" "website_backend" {
  name        = "website-backend"
  bucket_name = google_storage_bucket.website_bucket.name
  enable_cdn  = true
}

# Create a URL map to route requests to the backend bucket
resource "google_compute_url_map" "website_url_map" {
  name            = "website-url-map"
  default_service = google_compute_backend_bucket.website_backend.id
}

# Create a target HTTPS proxy to terminate SSL
resource "google_compute_target_https_proxy" "website_https_proxy" {
  name             = "website-https-proxy"
  url_map          = google_compute_url_map.website_url_map.id
  ssl_certificates = [google_compute_managed_ssl_certificate.website_cert.id]
}

# Create a global forwarding rule to route traffic to the proxy
resource "google_compute_global_forwarding_rule" "website_forwarding_rule" {
  name       = "website-forwarding-rule"
  target     = google_compute_target_https_proxy.website_https_proxy.id
  port_range = "443"
  ip_address = google_compute_global_address.website_ip.address
}

# OPTIONAL: HTTP-to-HTTPS Redirect (Left out for now to keep it simple, but recommended for production)
