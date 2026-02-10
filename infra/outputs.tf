output "bucket_url" {
  description = "URL of the bucket"
  value       = google_storage_bucket.website_bucket.url
}

output "website_url" {
  description = "URL of the static website"
  value       = "https://${var.domain_name}"
}

output "load_balancer_ip" {
  description = "The global static IP of the load balancer. Point your DNS 'A' record here."
  value       = google_compute_global_address.website_ip.address
}
