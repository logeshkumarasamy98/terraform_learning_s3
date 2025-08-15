variable "bucket_name" {
  description = "Terraform learning S3 bucket name"
  type        = string
  default     = "terraform-learning-bucket-logesh"
}

variable "region" {
  description = "value of region"
  type        = string
  default     = "ap-south-1"
}