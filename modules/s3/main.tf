resource "aws_s3_bucket" "private_bucket" {
  bucket = "private-bucket-${random_id.bucket_suffix.hex}"

  tags = {
    Name = "PrivateBucket"
  }
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}