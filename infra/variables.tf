variable "project_id" {
  description = "The ID of the GCP project"
  type        = string
}

variable "region" {
  description = "The region to deploy resources to"
  type        = string
  default     = "asia-south2"
}

variable "bucket_name" {
  description = "The name of the GCS bucket for the static website"
  type        = string
}
