resource "aws_organizations_organization" "main" {
  aws_service_access_principals = ["securityhub.amazonaws.com", "config.amazonaws.com"]
  feature_set                   = "ALL"
}

resource "aws_organizations_policy" "deny_regions" {
  name        = "example-deny-unapproved-regions"
  description = "Example SCP; review exemptions before deployment"
  type        = "SERVICE_CONTROL_POLICY"
  content = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Deny"
      Action    = "*"
      Resource  = "*"
      Condition = { StringNotEquals = { "aws:RequestedRegion" = ["us-east-1", "us-west-2"] } }
    }]
  })
}

resource "aws_accessanalyzer_analyzer" "account" {
  analyzer_name = "example-account-analyzer"
  type          = "ACCOUNT"
}

resource "aws_ssoadmin_permission_set" "security_readonly" {
  instance_arn     = "arn:aws:sso:::instance/ssoins-example12345"
  name             = "SecurityReadOnly"
  session_duration = "PT1H"
  description      = "Read-only security investigation role"
}
