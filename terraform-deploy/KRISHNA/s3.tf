resource "aws_s3_bucket" "usp_data" {
  bucket = "usp-solar-data-${random_id.rand.hex}"
  acl    = "private"

  tags = {
    Name = "UspDataBucket"
  }
}

resource "random_id" "rand" {
  byte_length = 4
}