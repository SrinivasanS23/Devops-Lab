terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
     azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
     local = {
      source  = "hashicorp/local"
      version = "1.4.0"
      

    }
  }
  backend "s3" {
    bucket = "srini-bucket2346"
    key = "terrform.tfstate"
    region = "eu-north-1"
    
  }
}

provider "aws" {
  
}
resource "aws_s3_bucket" "my_bucket" {
  bucket = "srinibucket230406"  # Must be globally unique
  
  tags = {
    Name        = "MyBucket"
    Environment = "Dev"
  }
}
resource "aws_s3_bucket" "existing" {
  bucket = "srini-bucket2346"
  
}

locals {
  content = "devops class"
}
resource "aws_instance" "srini_instance"{
  # Leave empty for now or add minimal attributes
   ami           = "ami-040bf97b1644734d8"
  instance_type = "t3.micro"
}
# resource "local_file" "srini" {
#     filename ="C:/Users/ssriraman/OneDrive - Deloitte (O365D)/Desktop/srini.txt"
#     content = var.content
#     file_permission = "0666"
  
# }
# resource "local_file" "test" {
#     filename ="C:/Users/ssriraman/OneDrive - Deloitte (O365D)/Desktop/test.txt"
#     content = local_file.srini.content
#     file_permission = "0666"
  
# }

