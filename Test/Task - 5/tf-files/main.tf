# Task 1: Create IAM Role
resource "aws_iam_role" "my_role" {
  name = var.KKE_ROLE_NAME

  # Standard trust policy for EC2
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

# Task 2: Create IAM Policy
resource "aws_iam_policy" "my_policy" {
  name = var.KKE_POLICY_NAME

  # Policy allowing listing of EC2 instances
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "ec2:DescribeInstances"
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}

# Task 3: Attach the policy to the role
resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.my_role.name
  policy_arn = aws_iam_policy.my_policy.arn
}