resource "aws_s3_bucket" "log_archive" {
  bucket = var.log_bucket_name
}
resource "aws_s3_bucket_public_access_block" "log_archive" {
  bucket                  = aws_s3_bucket.log_archive.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
resource "aws_kms_key" "log_archive" {
  description             = "Example log archive key"
  enable_key_rotation     = true
  deletion_window_in_days = 30
}
resource "aws_s3_bucket_server_side_encryption_configuration" "log_archive" {
  bucket = aws_s3_bucket.log_archive.id
  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.log_archive.arn
      sse_algorithm     = "aws:kms"
    }
  }
}
resource "aws_iam_openid_connect_provider" "github" {
  url             = "https://token.actions.githubusercontent.com"
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = ["0000000000000000000000000000000000000000"]
}
data "aws_iam_policy_document" "github_readonly_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }
    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = ["repo:${var.github_repository}:ref:refs/heads/main"]
    }
  }
}
resource "aws_iam_role" "github_readonly" {
  name                = "example-github-readonly"
  assume_role_policy  = data.aws_iam_policy_document.github_readonly_trust.json
  managed_policy_arns = ["arn:aws:iam::aws:policy/SecurityAudit"]
}
resource "aws_guardduty_detector" "main" {
  enable = true
}
resource "aws_securityhub_account" "main" {}
resource "aws_config_configuration_recorder" "main" {
  name     = "example-recorder"
  role_arn = aws_iam_role.config.arn
}
resource "aws_iam_role" "config" {
  name                = "example-config-recorder"
  assume_role_policy  = data.aws_iam_policy_document.config_trust.json
  managed_policy_arns = ["arn:aws:iam::aws:policy/service-role/AWS_ConfigRole"]
}
data "aws_iam_policy_document" "config_trust" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["config.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}
