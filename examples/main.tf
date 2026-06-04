provider "aws" {
  region = "us-east-1"
}

module "almacenamiento" {
  source = "../"

  bucket_name  = "auy1105-grupo3-ejemplo-datos"
  project_name = "AUY1105-proyecto2"

  common_tags = {
    Project   = "AUY1105-proyecto2"
    ManagedBy = "Terraform"
  }
}

output "bucket_name" {
  value = module.almacenamiento.bucket_name
}

output "bucket_arn" {
  value = module.almacenamiento.bucket_arn
}
