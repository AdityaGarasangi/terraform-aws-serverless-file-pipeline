output "bucket_name" {
  value = aws_s3_bucket.s3storage01.bucket
}

output "bucket_versioning" {
  value = aws_s3_bucket_versioning.s3storage01-versioning.versioning_configuration[0].status
}

output "bucket_encryption" {
  value = aws_s3_bucket_server_side_encryption_configuration.s3storage01-encrypt.rule[0].apply_server_side_encryption_by_default[0].sse_algorithm
}

output "bucket_lifecycle" {
  value = aws_s3_bucket_lifecycle_configuration.s3storage01-lifecycle.rule[0].expiration[0].days
}

output "dynamodb_table_name" {
  value = aws_dynamodb_table.dynamodb_table01.name
}

output "dynamodb_billing_mode" {
  value = aws_dynamodb_table.dynamodb_table01.billing_mode
}

output "dynamodb_recovery" {
  value = aws_dynamodb_table.dynamodb_table01.point_in_time_recovery[0].enabled
}