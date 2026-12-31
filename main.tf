terraform {
  required_version = ">= 1.5"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# --- English (Day 3 lab) ---

resource "aws_transcribe_vocabulary" "aws_terms" {
  vocabulary_name = "${var.project_name}-aws-vocabulary"
  language_code   = var.language_code

  phrases = [
    "Amazon-Web-Services",
    "EC-two-instances",
    "Lambda-functions",
    "S-three-buckets",
    "CloudWatch-logs",
    "Auto-Scaling-Groups",
    "Elastic-Load-Balancer",
    "RDS-database",
    "VPC-subnets",
    "IAM-roles"
  ]

  tags = {
    Name    = "${var.project_name}-aws-vocabulary"
    Project = var.project_name
    Purpose = "aws-terminology"
  }
}

resource "aws_transcribe_vocabulary_filter" "sensitive_filter" {
  vocabulary_filter_name = "${var.project_name}-security-filter"
  language_code          = var.language_code
  words                  = var.sensitive_words

  tags = {
    Name    = "${var.project_name}-security-filter"
    Project = var.project_name
    Purpose = "security-filtering"
  }
}

# --- Spanish (challenge) ---

# Phrases can't contain spaces or digits: words are joined with hyphens and
# numbers are spelled out in Spanish.
resource "aws_transcribe_vocabulary" "spanish_terms" {
  vocabulary_name = "${var.project_name}-spanish-vocabulary"
  language_code   = var.spanish_language_code

  phrases = [
    "Amazon-Web-Services",
    "instancias",
    "E.C.-dos",
    "funciones-Lambda",
    "buckets-S.-tres",
    "logs-CloudWatch"
  ]

  tags = {
    Name     = "${var.project_name}-spanish-vocabulary"
    Project  = var.project_name
    Language = "spanish"
  }
}

resource "aws_transcribe_vocabulary_filter" "spanish_filter" {
  vocabulary_filter_name = "${var.project_name}-spanish-filter"
  language_code          = var.spanish_language_code
  words                  = var.spanish_sensitive_words

  tags = {
    Name     = "${var.project_name}-spanish-filter"
    Project  = var.project_name
    Language = "spanish"
    Purpose  = "filter"
  }
}
