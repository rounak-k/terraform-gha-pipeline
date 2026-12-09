resource "aws_s3_bucket" "demo_bucket" {
    bucket = "my-gha-terraform-test-bucket"

    tags = {
        Environment = "Dev"
        ManagedBy   = "Terraform"
        pipeline    = "Github Actions"
    }
  
}

output "bucket_name" {
    value = aws_s3_bucket.demo_bucket.id
    description = "The name of the S3 bucket created by Terraform"
}