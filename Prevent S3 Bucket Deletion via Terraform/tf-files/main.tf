resource "aws_s3_bucket" "secure_bucket" {
  bucket = var.KKE_BUCKET_NAME

  # Lifecycle rule to prevent accidental deletion
  lifecycle {
    prevent_destroy = true
  }
}