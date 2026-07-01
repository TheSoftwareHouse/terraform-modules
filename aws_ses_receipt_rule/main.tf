resource "aws_ses_receipt_rule" "this" {
  name          = var.name
  rule_set_name = var.rule_set_name
  tls_policy    = var.tls_policy
  scan_enabled  = var.scan_enabled
  enabled       = var.enabled

  s3_action {
    bucket_name = var.bucket_name
    position    = var.position
  }
}
