resource "aws_secretsmanager_secret" "app_secret" {
  name = var.KKE_SECRET_NAME
}

resource "aws_secretsmanager_secret_version" "app_secret_val" {
  secret_id     = aws_secretsmanager_secret.app_secret.id
  secret_string = var.KKE_SECRET_VALUE
}

# --- 2. Create IAM Role ---
resource "aws_iam_role" "app_role" {
  name = var.KKE_ROLE_NAME

  # Trust policy for EC2
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

# --- 3. Create Inline IAM Policy ---
resource "aws_iam_role_policy" "app_policy" {
  name = var.KKE_POLICY_NAME
  role = aws_iam_role.app_role.id

  # Policy allowing retrieval of the specific secret
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]
        Resource = aws_secretsmanager_secret.app_secret.arn
      }
    ]
  })
}