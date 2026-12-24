resource "aws_athena_workgroup" "security" {
  name = "example-security-hunting"
  configuration {
    enforce_workgroup_configuration    = true
    publish_cloudwatch_metrics_enabled = true
    result_configuration {
      output_location = "s3://${var.log_bucket_name}/athena-results/"
      encryption_configuration {
        encryption_option = "SSE_KMS"
        kms_key_arn       = aws_kms_key.log_archive.arn
      }
    }
  }
}

resource "aws_glue_catalog_database" "security_logs" {
  name = "example_security_logs"
}

resource "aws_glue_catalog_table" "cloudflare_workers" {
  name          = "workers_logpush"
  database_name = aws_glue_catalog_database.security_logs.name
  table_type    = "EXTERNAL_TABLE"
  parameters    = { EXTERNAL = "TRUE", classification = "json" }
  storage_descriptor {
    location      = "s3://${var.log_bucket_name}/cloudflare/"
    input_format  = "org.apache.hadoop.mapred.TextInputFormat"
    output_format = "org.apache.hadoop.hive.ql.io.HiveIgnoreKeyTextOutputFormat"
    ser_de_info { serialization_library = "org.openx.data.jsonserde.JsonSerDe" }
    columns {
      name = "event_time"
      type = "string"
    }
    columns {
      name = "route"
      type = "string"
    }
    columns {
      name = "response_status"
      type = "int"
    }
    columns {
      name = "outcome"
      type = "string"
    }
  }
}
