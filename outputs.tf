output "bucket_name" {
  description = "Nombre del bucket S3 creado"
  value       = aws_s3_bucket.this.bucket
}

output "bucket_arn" {
  description = "ARN del bucket S3"
  value       = aws_s3_bucket.this.arn
}

output "bucket_id" {
  description = "ID del bucket S3"
  value       = aws_s3_bucket.this.id
}

output "bucket_region" {
  description = "Región donde se creó el bucket"
  value       = aws_s3_bucket.this.region
}
