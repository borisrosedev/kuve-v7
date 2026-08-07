locals {
  iam_prefix = "${var.author}-${var.context}"
}

data "aws_iam_policy_document" "policy_document" {
  statement {
    effect = var.iam_policy_document_effect

    principals {
      type        = var.principal_type
      identifiers = var.principal_identifiers
    }

    actions = var.iam_policy_document_actions
  }
}

# ⚠️ the policy document can be used both in a role and a policy

resource "aws_iam_role" "role" {
  name               = "${local.iam_prefix}-role"
  assume_role_policy = data.aws_iam_policy_document.policy_document.json
}

resource "aws_iam_policy" "policy" {
  name        = "${local.iam_prefix}-policy"
  description = var.iam_policy_description
  policy      = data.aws_iam_policy_document.policy_document.json
}

# both must use policy document before getting attached to one another

resource "aws_iam_role_policy_attachment" "policy-role-attach" {
  role       = aws_iam_role.role.name
  policy_arn = aws_iam_policy.policy.arn
}
