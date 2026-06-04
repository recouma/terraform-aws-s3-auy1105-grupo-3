# Módulo de Almacenamiento — terraform-aws-s3-auy1105-grupo-3

## Objetivos

Módulo reutilizable de Terraform para la gestión de buckets S3 en AWS:
- Creación de bucket S3 con nombre configurable.
- Versionado de objetos habilitado por defecto.
- Encriptación server-side (SSE-S3 / SSE-KMS).
- Bloqueo de acceso público por defecto.

## Uso básico

```hcl
module "almacenamiento" {
  source = "github.com/recouma/terraform-aws-s3-auy1105-grupo-3?ref=v1.0.0"

  bucket_name  = "mi-bucket-datos"
  project_name = "mi-proyecto"
}
```

## Variables de entrada

| Variable | Tipo | Requerida | Descripción |
|---|---|---|---|
| `bucket_name` | `string` | Sí | Nombre del bucket (globalmente único) |
| `project_name` | `string` | Sí | Prefijo para nombres |
| `force_destroy` | `bool` | No | Eliminar con objetos (default: false) |
| `versioning_enabled` | `bool` | No | Versionado (default: true) |
| `sse_algorithm` | `string` | No | Encriptación (default: AES256) |
| `block_public_access` | `bool` | No | Bloquear público (default: true) |
| `common_tags` | `map(string)` | No | Tags adicionales |

## Outputs

| Output | Descripción |
|---|---|
| `bucket_name` | Nombre del bucket S3 |
| `bucket_arn` | ARN del bucket |
| `bucket_id` | ID del bucket |
| `bucket_region` | Región del bucket |

## Dependencias

- Terraform >= 1.2.0
- Provider AWS >= 5.0, < 7.0

## Autores

- Daniel Tapia Sobarzo — [@recouma](https://github.com/recouma)
- Carlos Rodrigo Cuevas Núñez — [@carlcuevas](https://github.com/carlcuevas)

