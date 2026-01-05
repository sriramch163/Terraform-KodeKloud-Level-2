resource "aws_cloudformation_stack" "dynamodb_stack" {
  # Task 1: Create a stack named devops-dynamodb-stack-t1q1
  name = "devops-dynamodb-stack-t1q1"

  # Task 5: Use the local variable that is already provided
  template_body = local.cf_template_body

  # Mapping the variable to the CloudFormation template parameter
  parameters = {
    TableName = var.KKE_DYNAMODB_TABLE_NAME
  }

  # Task 3: Add a lifecycle block to ignore changes to the parameters attribute
  lifecycle {
    ignore_changes = [parameters]
  }
}