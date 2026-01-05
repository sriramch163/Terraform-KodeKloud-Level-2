resource "aws_s3_bucket" "protected_bucket" {
  bucket = var.KKE_BUCKET_NAME

  # Task 2 & 3: Apply the prevent_destroy lifecycle rule
  lifecycle {
    prevent_destroy = true
  }
}