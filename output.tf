output "name" {
  value = aws_s3_bucket.bucket.id
}

output "bucket_website_url" {
  value = aws_s3_bucket_website_configuration.my_site.website_endpoint
}