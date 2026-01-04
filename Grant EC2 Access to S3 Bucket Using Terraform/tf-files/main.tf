resource "aws_s3_bucket" "logs_bucket" {
  bucket = var.KKE_BUCKET_NAME
  force_destroy = true 
}

resource "aws_iam_role" "ec2_role" {
  name = var.KKE_ROLE_NAME

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_policy" "s3_access_policy" {
  name        = var.KKE_POLICY_NAME
  description = "Allow S3 PutObject"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "s3:PutObject"
        Effect   = "Allow"
        
        Resource = "${aws_s3_bucket.logs_bucket.arn}/*"
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_s3_access" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.s3_access_policy.arn
}

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "${var.KKE_ROLE_NAME}-profile"
  role = aws_iam_role.ec2_role.name
}

resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux_2.id
  instance_type = "t2.micro" 

  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  tags = {
    Name = "xfusion-ec2"
  }
}