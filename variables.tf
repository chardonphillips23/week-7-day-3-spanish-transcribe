variable "aws_region" {
  description = "AWS region where the Transcribe resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Unique project name prefix used in AWS resource names"
  type        = string
}

variable "language_code" {
  description = "Language code used by the English vocabulary and filter"
  type        = string
  default     = "en-US"
}

variable "sensitive_words" {
  description = "English words masked in the transcript"
  type        = list(string)
  default     = ["password", "secret", "token"]
}

variable "spanish_language_code" {
  description = "Language code used by the Spanish vocabulary and filter"
  type        = string
  default     = "es-US"
}

variable "spanish_sensitive_words" {
  description = "Spanish words masked in the transcript (one word per entry)"
  type        = list(string)
  default     = ["clave", "secreto", "token", "código"]
}
