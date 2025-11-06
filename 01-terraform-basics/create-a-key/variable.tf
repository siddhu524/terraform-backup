variable "region"{
    description = "AWS Region"
    type = string
    default = "us-east-1"
}

variable "key_name"{
    description="name of the key"
    type = string
    default = "ssh_key"

}

variable "private_key_path"{
    description = "Where to write the private key"
    type = string
    default = "./ssh_key.pem"
}

