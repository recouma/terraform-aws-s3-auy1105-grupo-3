variable "bucket_name" {
  description = "Nombre del bucket S3 (debe ser globalmente único)"
  type        = string
  validation {
    condition     = length(var.bucket_name) >= 3 && length(var.bucket_name) <= 63
    error_message = "El nombre del bucket debe tener entre 3 y 63 caracteres."
  }
}

variable "force_destroy" {
  description = "Permitir eliminar el bucket aunque contenga objetos"
  type        = bool
  default     = false
}

variable "versioning_enabled" {
  description = "Habilitar versionado de objetos en el bucket"
  type        = bool
  default     = true
}

variable "sse_algorithm" {
  description = "Algoritmo de encriptación server-side (aws:kms o AES256)"
  type        = string
  default     = "AES256"
}

variable "block_public_access" {
  description = "Bloquear todo acceso público al bucket"
  type        = bool
  default     = true
}

variable "project_name" {
  description = "Nombre del proyecto, usado como prefijo en los tags"
  type        = string
}

variable "common_tags" {
  description = "Tags comunes aplicados a todos los recursos del módulo"
  type        = map(string)
  default = {
    ManagedBy = "Terraform"
  }
}
