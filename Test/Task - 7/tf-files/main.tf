provider "aws" {
  region = "us-east-1"
}

# Task 1: Create S3 Bucket
resource "aws_s3_bucket" "bucket" {
  bucket = "devops-lifecycle-25514-t4q1"
}

# Task 2: Enable Versioning
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Task 3: Add Lifecycle Rule
resource "aws_s3_bucket_lifecycle_configuration" "lifecycle" {
  bucket = aws_s3_bucket.bucket.id

  rule {
    id     = "devops-lifecycle-rule-t4q1"
    status = "Enabled"

    # Transition to STANDARD_IA after 30 days
    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }

    # Expiration after 365 days
    expiration {
      days = 365
    }
  }
}