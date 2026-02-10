output "bucket_url" {
  description = "URL of the bucket"
  value       = google_storage_bucket.website_bucket.url
}

output "website_url" {
  description = "URL of the static website"
  value       = "https://storage.googleapis.com/${var.bucket_name}/index.html"
}
