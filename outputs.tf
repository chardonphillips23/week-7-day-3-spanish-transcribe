output "aws_region" {
  description = "AWS region used"
  value       = var.aws_region
}

output "project_name" {
  description = "Unique project name prefix"
  value       = var.project_name
}

output "vocabulary_name" {
  description = "English vocabulary name"
  value       = aws_transcribe_vocabulary.aws_terms.vocabulary_name
}

output "vocabulary_filter_name" {
  description = "English vocabulary filter name"
  value       = aws_transcribe_vocabulary_filter.sensitive_filter.vocabulary_filter_name
}

output "spanish_language_code" {
  description = "Language code for the Spanish transcription job"
  value       = var.spanish_language_code
}

output "spanish_vocabulary_name" {
  description = "Spanish vocabulary name"
  value       = aws_transcribe_vocabulary.spanish_terms.vocabulary_name
}

output "spanish_vocabulary_arn" {
  description = "Spanish vocabulary ARN"
  value       = aws_transcribe_vocabulary.spanish_terms.arn
}

output "spanish_vocabulary_filter_name" {
  description = "Spanish vocabulary filter name"
  value       = aws_transcribe_vocabulary_filter.spanish_filter.vocabulary_filter_name
}

output "spanish_vocabulary_filter_arn" {
  description = "Spanish vocabulary filter ARN"
  value       = aws_transcribe_vocabulary_filter.spanish_filter.arn
}
