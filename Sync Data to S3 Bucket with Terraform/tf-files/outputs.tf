output "new_kke_bucket_name" {
  description = "The name of the new bucket created."
  value       = aws_s3_bucket.new_bucket.id
}

output "new_kke_bucket_acl" {
  description = "The ACL of the new bucket created."
  value       = aws_s3_bucket_acl.new_bucket_acl.acl
}