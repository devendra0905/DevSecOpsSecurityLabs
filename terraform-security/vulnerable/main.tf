provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "bad_bucket" {
  bucket = "devendra-demo-insecure-bucket-example"
  acl    = "public-read"
}

resource "aws_security_group" "bad_sg" {
  name        = "allow-all-ssh"
  description = "Insecure SSH open to the world"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
