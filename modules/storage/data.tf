data "aws_iam_policy_document" "s3_tls_only" {
    statement {
      sid = "DenyInsecureTraffic"
      effect = "Deny"
      actions = ["s3:*"]

      resources = [
        aws_s3_bucket.s3storage01.arn,
        "${aws_s3_bucket.s3storage01.arn}/*",
      ]

      principals {
        type = "*"
        identifiers = ["*"]
      }

      condition {
        test = "Bool"
        variable = "aws:SecureTrasnport"
        values = ["false"]
      }
    }
}