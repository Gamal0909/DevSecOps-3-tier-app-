variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "eu-north-1"
}

variable "ecr_name" {
  description = "Name of the ECR repository"
  type        = list(string)
  default     = ["devsecops-ecr-frontend", "devsecops-ecr-backend"]
}