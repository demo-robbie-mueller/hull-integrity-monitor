
provider "aws" {
  profile = var.profile
  region  = var.region
}

provider "aws" {
  alias      = "plain_text_access_keys_provider"
  region     = "us-west-1"
  access_key = "AKIAEXAMPLE0NOTREAL0"
  secret_key = "EXAMPLEDUMMYSECRETKEYnotreal0000000000"
}

terraform {
  backend "s3" {
    encrypt = true
  }
}
