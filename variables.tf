# Required

variable "endpoint_environment_variables" {
  description = "A map of environment variables to apply to the Endpoint Lambda function"
  type        = map(string)
  sensitive   = true
}

variable "task_environment_variables" {
  description = "A map of environment variables to apply to the Task Lambda function"
  type        = map(string)
  sensitive   = true
}

variable "s3_bucket" {
  description = "Name of the S3 bucket that contains the Lambda deployment packages"
  type        = string
}

variable "endpoint_s3_key" {
  description = "S3 object key for the deployment package of the Endpoint function"
  type        = string
}

variable "task_s3_key" {
  description = "	S3 object key for the deployment package of the Task function"
  type        = string
}

# Optional

variable "ec2_instance_arns" {
  description = "A list of EC2 instance ARNs to manage"
  type        = list(string)
  default     = []
}

variable "enable_counter_table" {
  description = "Create a DynamoDB table for counters and give the Task Lambda function access to it"
  type        = bool
  default     = false
}

variable "endpoint_timeout" {
  description = "The timeout for the Endpoint Lambda function"
  type        = number
  default     = 3
}

variable "log_format" {
  description = "The log format for the CloudWatch logs"
  type        = string
  default     = "JSON"
}

variable "name" {
  description = "The name of the resources"
  type        = string
  default     = "chattingway"
}

variable "retention_in_days" {
  description = "The number of days to retain logs in CloudWatch"
  type        = number
  default     = 3
}

variable "runtime" {
  description = "The runtime for the Lambda functions"
  type        = string
  default     = "provided.al2023"
}

variable "ssm_instance_arns" {
  description = "A list of EC2 instance ARNs that the Task Lambda function can run shell commands on through SSM Run Command"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default     = {}
}

variable "task_timeout" {
  description = "The timeout for the Task Lambda function"
  type        = number
  default     = 300
}
