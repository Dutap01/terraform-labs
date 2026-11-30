terraform {
    required_version = "~> 1.8.0"

    required_providers {
        random = {
            version = "<= 3.0.0, <3.6.0"
        }
        aws = {
            version = "~> 5.0"
        }
    }
    cloud {
    organization = "<MY_ORG_NAME>"

    workspaces {
        name = "my-first-workspace"
        }
    }
    backend "local" {
        path = "relative/path/to/terraform.tfstate"
    }
}

