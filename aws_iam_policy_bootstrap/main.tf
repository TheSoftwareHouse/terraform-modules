# Creates the policy once with a starting document. Later edits to the document
# are owned by the account's team, so Terraform ignores them.
resource "aws_iam_policy" "this" {
  name        = var.name
  path        = var.path
  description = var.description
  policy      = var.policy
  tags        = var.tags

  lifecycle {
    ignore_changes = [policy]
  }
}
