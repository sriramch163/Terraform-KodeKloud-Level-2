variable "region" {
  description = "AWS Region"
  default     = "us-east-1"
}

variable "KKE_BUCKET_NAME" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "KKE_POLICY_NAME" {
  description = "The name of the IAM policy"
  type        = string
}

variable "KKE_ROLE_NAME" {
  description = "The name of the IAM role"
  type        = string
}