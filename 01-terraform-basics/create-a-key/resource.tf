resource "tls_private_key" "web"{
    algorithm = "RSA"
    rsa_bits = 2048

}


#upload public key to aws
resource "aws_key_pair" "web"{
    key_name = var.key_name
    public_key = tls_private_key.web.public_key_openssh
}



resource "local_file" "private_key" {
  content         = tls_private_key.web.private_key_pem
  filename        = var.private_key_path
  file_permission = "0400"
}
