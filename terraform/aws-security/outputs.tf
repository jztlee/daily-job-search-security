output "log_archive_bucket" { value = aws_s3_bucket.log_archive.bucket }
output "github_readonly_role" { value = aws_iam_role.github_readonly.arn }
