resource "aws_s3_bucket" "wordpress_bucket" {
  bucket = "datacenter-s3-19660"
}

resource "aws_s3_bucket_acl" "wordpress_bucket_acl" {
  bucket = aws_s3_bucket.wordpress_bucket.id
  acl    = "private"
}

resource "aws_s3_bucket" "new_bucket" {
  bucket = var.KKE_BUCKET
}

resource "aws_s3_bucket_acl" "new_bucket_acl" {
  bucket = aws_s3_bucket.new_bucket.id
  acl    = "private"
}

resource "null_resource" "data_migration" {
  triggers = {
    bucket_id = aws_s3_bucket.new_bucket.id
  }

  provisioner "local-exec" {
    command = "aws s3 sync s3://${aws_s3_bucket.wordpress_bucket.bucket} s3://${aws_s3_bucket.new_bucket.id}"
  }

  depends_on = [aws_s3_bucket.new_bucket]
}