terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

#creating a budget 
resource "aws_budgets_budget" "company_budget" {
  name              = "companybudget"
  budget_type       = "COST"
  limit_amount      = "100"
  limit_unit        = "USD"
  time_period_end   = "2025-09-25_00:00"
  time_period_start = "2025-09-23_12:31"
  time_unit         = "MONTHLY"
}