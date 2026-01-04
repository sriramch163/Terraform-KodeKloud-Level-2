resource "aws_s3_bucket" "b" {
  bucket = "datacenter-lifecycle-18511"
}


resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.b.id
  versioning_configuration {
    status = "Enabled"
  }
}


resource "aws_s3_bucket_lifecycle_configuration" "lifecycle_config" {
  bucket = aws_s3_bucket.b.id

  rule {
    id     = "datacenter-lifecycle-rule"
    status = "Enabled"

    
    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }

    
    expiration {
      days = 365
    }
  }
}