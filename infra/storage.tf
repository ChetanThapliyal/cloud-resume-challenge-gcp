resource "google_storage_bucket" "website_bucket" {
  name          = var.bucket_name
  location      = var.region
  force_destroy = true

  uniform_bucket_level_access = true

  website {
    main_page_suffix = "index.html"
    not_found_page   = "404.html"
  }

  cors {
    origin          = ["*"]
    method          = ["GET", "HEAD", "PUT", "POST", "DELETE"]
    response_header = ["*"]
    max_age_seconds = 3600
  }
}

# Public access is REMOVED for Secure Architecture (ADR-004)
# The bucket will be accessed via Load Balancer (Step 5)
# resource "google_storage_bucket_iam_member" "public_rule" {
#   bucket = google_storage_bucket.website_bucket.name
#   role   = "roles/storage.objectViewer"
#   member = "allUsers"
# }
