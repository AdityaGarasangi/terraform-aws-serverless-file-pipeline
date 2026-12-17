# S3 bucket provisioning
resource "aws_s3_bucket" "s3storage01" {
  bucket        = "${var.bucket_name}-data"
  force_destroy = false

  tags = locals.common_tags
}

resource "aws_s3_bucket_public_access_block" "s3storage01-acl" {
  bucket = aws_s3_bucket.s3storage01.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_policy" "s3storage01-tls-only" {
    bucket = aws_s3_bucket.s3storage01.id
    policy = data.aws_iam_policy_document.s3_tls_only

    depends_on = [ aws_s3_bucket_public_access_block.s3storage01-acl ]
}

resource "aws_s3_bucket_versioning" "s3storage01-versioning" {
  bucket = aws_s3_bucket.s3storage01.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3storage01-encrypt" {
  bucket = aws_s3_bucket.s3storage01.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.kms_key_arn != null ? "aws:kms" : "AES256"
      kms_master_key_id = var.kms_key_arn != null ? var.kms_key_arn : null
    }
    bucket_key_enabled = var.kms_key_arn != null ? true : false
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "s3storage01-lifecycle" {
  bucket = aws_s3_bucket.s3storage01.id

  rule {
    id     = "cleanup-bucket"
    status = "Enabled"

    filter {}

    abort_incomplete_multipart_upload {
      days_after_initiation = 30
    }

    transition {
      days          = 120
      storage_class = "GLACIER_IR"
    }

    expiration {
      days = 1000
    }
  }
}

# DynamoDB provisioning
resource "aws_dynamodb_table" "dynamodb_table01" {
  name         = var.dynamodb_table01_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = var.dynamodb_hash_key

  attribute {
    name = var.dynamodb_hash_key
    type = var.dynamodb_hash_key_type
  }

  point_in_time_recovery {
    enabled = true
  }

  tags = locals.common_tags
}