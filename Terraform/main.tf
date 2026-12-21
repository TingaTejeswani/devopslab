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
  }
  backend "s3"{
    bucket = "tejeswanibucket"
    key    = "terraform-dev.tfstate"
    region = "eu-north-1"
  }
}


provider "aws" {
  # Configuration options
  region     = local.aws_region
}
provider "azurerm" {

}
# resource "aws_vpc" "vpc01"{

# }

# resource "aws_vpc" "vpc02"{

# }
resource "local_file" "example" {
  content         = local.content
  filename        = "${path.module}/hello.txt"
  file_permission = "0644"
}


# Create an AMI that will start a machine whose root device is backed by
# an EBS volume populated from a snapshot. We assume that such a snapshot
# already exists with the id "snap-xxxxxxxx".

resource "aws_s3_bucket" "demo"{
  bucket = "tejeswanibucket1"
  tags={
    name        = "Terraform demo"
    Environment = "Dev"
  }

}
# resource "aws_secretmanager_secret" "demo" {
#   name        = "my-demo-secret"
#   description = "This is an example secret created by Terraform"
# }

resource "aws_s3_bucket" "example"{
  bucket = "tejeswanibucket1"
  tags={
    name        = "Terraform demo bucket"
    Environment = "Dev"
    Application = "Devops"
  }
  #lifecycle{
   # prevent_destroy = true
 # }
}
resource "aws_s3_bucket" "existing" {
  bucket = "tejeswanibucket1"
}
locals {
  content = "devops class"
  
  aws_region = "eu-north-1"
  }
  resource "aws_instance" "tejeswaniinstance" {
    instance_type = "t3.micro"
  }