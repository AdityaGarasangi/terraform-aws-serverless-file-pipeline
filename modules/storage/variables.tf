variable "bucket_name" {
  type = string
}

variable "kms_key_arn" {
  type    = string
  default = "null"
}

variable "dynamodb_table01_name" {
  type = string
}

variable "dynamodb_hash_key" {
  type = string
}

variable "dynamodb_hash_key_type" {
  type = string
}