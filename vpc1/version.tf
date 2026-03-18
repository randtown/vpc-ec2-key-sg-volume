terraform {
          required_providers {
          aws = { 
            source = "hashicorp/aws" 
            version = "6.36.0" 
        } 
    } 
} 
            
              
    provider "aws" {        
            region = "us-east-1" 
    # Configuration options 
}

# Terraform backend configuration
terraform {
  backend "s3" {
    bucket = "rt-w7-terraformbucket"
    key    = "qa/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
  }
}