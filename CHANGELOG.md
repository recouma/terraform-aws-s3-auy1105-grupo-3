# Changelog

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.0.0/).
Versionado según [Semantic Versioning](https://semver.org/lang/es/).

## [1.0.0] - 2025-XX-XX

### Added
- Recurso `aws_s3_bucket` con nombre configurable.
- Recurso `aws_s3_bucket_versioning` habilitado por defecto.
- Recurso `aws_s3_bucket_server_side_encryption_configuration` con SSE-S3.
- Recurso `aws_s3_bucket_public_access_block` bloqueando acceso público.
- Archivo `variables.tf` con validaciones para el nombre del bucket.
- Archivo `outputs.tf` con bucket_name, bucket_arn y bucket_id.
- Carpeta `examples/` con ejemplo funcional.
- Documentación completa en `README.md`.

## [0.1.0] - 2025-XX-XX

### Added
- Estructura inicial del módulo (main.tf, variables.tf, outputs.tf, versions.tf).
- Definición básica de bucket S3.
