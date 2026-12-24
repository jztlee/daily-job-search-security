variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "log_bucket_name" {
  type    = string
  default = "example-security-logs"
}

variable "github_repository" {
  type    = string
  default = "jztlee/ai-agent-cloud-security-architecture"
}
