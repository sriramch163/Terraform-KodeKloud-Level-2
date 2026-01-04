resource "aws_cloudformation_stack" "dynamodb_stack" {
  # 1. Create a CloudFormation stack named devops-dynamodb-stack
  name = "devops-dynamodb-stack"

  # Reference the local variable containing the JSON
  template_body = local.cf_template_body

  # 3. Lifecycle block to ignore changes to parameters attribute
  lifecycle {
    ignore_changes = [parameters]
  }
}