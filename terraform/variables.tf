variable "region" {
  description = "The region to deploy the infrastructure in"
  type        = string
  default     = "eu-west-1"
}

variable "profile" {
  description = "The profile to use for the AWS CLI"
  type        = string
  default     = "dc" # echo $AWS_PROFILE in the terminal
}
