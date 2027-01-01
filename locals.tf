locals {
  counter_policy_jsons = var.enable_counter_table ? [jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "dynamodb:UpdateItem",
          "dynamodb:Query",
        ]
        Resource = [module.counter_table.dynamodb_table_arn]
      }
    ]
  })] : []

  ec2_policy_jsons = length(var.ec2_instance_arns) > 0 ? [jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:StartInstances",
          "ec2:StopInstances",
          "ec2:RebootInstances",
        ]
        Resource = var.ec2_instance_arns
      },
      {
        # DescribeInstances does not support resource-level permissions
        Effect   = "Allow"
        Action   = ["ec2:DescribeInstances"]
        Resource = "*"
      }
    ]
  })] : []

  ssm_policy_jsons = length(var.ssm_instance_arns) > 0 ? [jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = ["ssm:SendCommand"]
        Resource = concat(
          var.ssm_instance_arns,
          ["arn:aws:ssm:*::document/AWS-RunShellScript"],
        )
      },
      {
        # GetCommandInvocation does not support resource-level permissions
        Effect   = "Allow"
        Action   = ["ssm:GetCommandInvocation"]
        Resource = "*"
      }
    ]
  })] : []

  # Add new policies at the end, because the IAM policy names contain the list index
  task_policy_jsons = concat(local.ec2_policy_jsons, local.counter_policy_jsons, local.ssm_policy_jsons)
}
