
resource "aws_sns_topic" "this" {
  name          = "pipelines-approvals"
  display_name  = "pipelines-approvals"
  tags    = merge(local.tags, tomap({"Name"= "${var.cust_name}-sns-topic"}))
}

#
# resource "aws_sns_topic_subscription" "target" {
#   topic_arn = aws_sns_topic.dat_pipelines_approvals.arn
#   protocol  = "lambda"
#   endpoint  = aws_lambda_function.dat_slack_notification.arn
# }

# resource "aws_sns_topic_subscription" "lambda" {
#   topic_arn = "${aws_sns_topic.dat_pipelines_approvals.arn}"
#   protocol  = "lambda"
#   endpoint  =  "${aws_lambda_function.approval_notification.arn}"
# }