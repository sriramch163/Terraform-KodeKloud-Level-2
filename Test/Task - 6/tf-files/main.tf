resource "aws_iam_user" "lb_user" {
  name = var.KKE_USER_NAME

  # Task 2: Use local-exec to log a confirmation message
  provisioner "local-exec" {
    command = "echo 'KKE ${self.name} has been created successfully!' > /home/bob/terraform/t3q2/KKE_user_created.log"
  }
}