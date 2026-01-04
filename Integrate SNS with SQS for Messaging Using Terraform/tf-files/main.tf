resource "aws_sns_topic" "nautilus_topic" {
  name = "nautilus-sns-topic"
}

resource "aws_sqs_queue" "nautilus_queue" {
  name = "nautilus-sqs-queue"
}

resource "aws_sns_topic_subscription" "topic_subscription" {
  topic_arn = aws_sns_topic.nautilus_topic.arn
  protocol  = "sqs"
  endpoint  = aws_sqs_queue.nautilus_queue.arn
}