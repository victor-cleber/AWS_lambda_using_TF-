#How do I deploy AWS Lambda using Terraform? [https://www.youtube.com/watch?v=JSR7U700h0U]

# 1. aws_iam_role
# 2. aws_iam_policy
# 3. aws_iam_role_policy_attachment
# 4. data "archive_file"
# 5. aws_lambda_function

# terraform init
# terraform plan
# terraform apply
# 4 resources created

#AWS console 
#Create Test event
#the parameter should be as JSON format

provider "aws" {
  region = "ap-southeast-2"
  #shared_credentials_files = ["/home/user/.aws/credentials"]
  default_tags {
    tags = {
      managed_by = "SRE"
      author     = "Victor Cleber"
    }
  }
}

resource "aws_iam_role" "lambda_role" {
  name               = "terraform_aws_lambda_role"
  assume_role_policy = <<EOF
    {
        "Version" :"2012-10-17",
        "Statement": [
            {
                "Action": "sts:AssumeRole",
                "Principal": {
                    "Service": "lambda.amazonaws.com"
                },
                "Effect": "Allow",
                "Sid": ""
            }
        ]
    }
    EOF
}

resource "aws_iam_policy" "iam_policy_for_lambda" {
  name        = "aws_iam_policy_for_terraform_aws_lambda_role"
  path        = "/"
  description = "AWS IAM Policy for managing aws lambda role"
  policy      = <<EOF
  {
        "Version": "2012-10-17",
        "Statement": [
            {
                "Action": [
                    "logs:CreateLogGroup",
                    "logs:CreateLogStream",
                    "logs:PutLogEvents"
                ],
                "Resource": "arn:aws:logs:*:*:*",
                "Effect" : "Allow",
                "Sid": ""
            }
        ]
  }
  EOF
}

#Policy Attachment on the role
resource "aws_iam_role_policy_attachment" "atach_iam_policy_to_iam_role" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.iam_policy_for_lambda.arn
}

#Generates an archive from content, a file, or a directory of files
data "archive_file" "zip_the_python_code" { #terraform will create the zip file from source_dir to output_path
  type        = "zip"
  source_dir  = "${path.module}/python/"
  output_path = "${path.module}/hello-python.zip"
}

#Create a lambda function
#In terraform ${path.module} is the current directory
resource "aws_lambda_function" "terraform_lambda_func" {
  description   = "Terraform Lambda function"
  filename      = "${path.module}/hello-python.zip"
  function_name = "Jhooq-Lambda-function"
  role          = aws_iam_role.lambda_role.arn
  handler       = "hello-python.lambda_handler" #name_of_file.function_name
  runtime       = "python3.8"
  depends_on    = [aws_iam_role_policy_attachment.atach_iam_policy_to_iam_role]
}

output "terraform_aws_role_output" {
  value = aws_iam_role.lambda_role.name
}

output "terraform_aws_role_arn_output" {
  value = aws_iam_role.lambda_role.arn
}

output "terraform_loggint_arn_output" {
  value = aws_iam_policy.iam_policy_for_lambda.arn
}