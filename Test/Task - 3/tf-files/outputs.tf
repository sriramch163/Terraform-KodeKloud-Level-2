variable "KKE_SECRET_NAME" {
  description = "Name for the Secrets Manager secret"
  type        = string
  default     = "devops-app-secret-t2q5"
}

variable "KKE_SECRET_VALUE" {
  description = "Value for the secret"
  type        = string
  # The JSON string provided in the task
  default     = "{\"db_user\":\"admin\",\"db_pass\":\"supersecret\"}"
}

variable "KKE_ROLE_NAME" {
  description = "Name for the IAM role"
  type        = string
  default     = "devops-app-role-t2q5"
}

variable "KKE_POLICY_NAME" {
  description = "Name for the IAM policy"
  type        = string
  default     = "devops-app-policy-t2q5"
}