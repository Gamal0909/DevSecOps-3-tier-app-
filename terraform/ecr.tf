resource "aws_ecr_repository" "devsecops_ecr" {
  for_each = toset(var.ecr_name)

  name                 = "devsecops-ecr-${each.key}"
  image_tag_mutability = "MUTABLE"

  encryption_configuration {
    encryption_type = "KMS"
  }

  image_scanning_configuration {
    scan_on_push = true
  }
  tags = {
    Name = "devsecops-ecr-${each.key}"
  }
}