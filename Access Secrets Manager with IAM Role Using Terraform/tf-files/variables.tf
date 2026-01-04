variable "KKE_SECRET_NAME" {
  description = "Name for the Secrets Manager secret"
  default     = "devops-app-secret"
}

variable "KKE_SECRET_VALUE" {
  description = "Value for the secret"
  default     = "{\"db_user\":\"admin\",\"db_pass\":\"supersecret\"}"
}

variable "KKE_ROLE_NAME" {
  description = "Name for the IAM role"
  default     = "devops-app-role"
}

variable "KKE_POLICY_NAME" {
  description = "Name for the IAM policy"
  default     = "devops-app-policy"
}