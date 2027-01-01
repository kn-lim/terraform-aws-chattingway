terraform {
  required_version = ">= 1.15"
}

locals {
  name                       = "dreamingway-bot"
  counter_discord_admin_role = ""
  discord_bot_public_key     = ""
  discord_bot_token          = ""

  # Upload the deployment packages to S3 at these keys before you apply the module.
  # The module ignores later changes to the code, so update the Lambda functions outside of Terraform, for example with CI.
  s3_bucket       = "my-s3-bucket"
  endpoint_s3_key = "path/to/endpoint/bootstrap.zip"
  task_s3_key     = "path/to/task/bootstrap.zip"
}

module "dreamingway-bot" {
  source = "github.com/kn-lim/terraform-aws-chattingway?ref=v2.6.0" # x-release-please-version

  # Required

  s3_bucket       = local.s3_bucket
  endpoint_s3_key = local.endpoint_s3_key
  task_s3_key     = local.task_s3_key
  endpoint_environment_variables = {
    DISCORD_BOT_PUBLIC_KEY = local.discord_bot_public_key
    TASK_FUNCTION_NAME     = "${local.name}-task"
  }
  task_environment_variables = {
    DISCORD_BOT_TOKEN          = local.discord_bot_token
    COUNTER_TABLE_NAME         = "${local.name}-counters"
    COUNTER_DISCORD_ADMIN_ROLE = local.counter_discord_admin_role
  }

  # Optional

  name = local.name
  # log_format            = "JSON"
  # retention_in_days     = 3
  # runtime               = "provided.al2023"
  # endpoint_timeout      = 3
  # task_timeout          = 300
  # ec2_instance_arns     = []
  # ssm_instance_arns     = []
  # enable_counter_table  = true
  # tags = {
  #   App = local.name
  # }
}

output "api_endpoint" {
  description = "The endpoint for the API Gateway."
  value       = module.dreamingway-bot.api_endpoint
}
