provider "aws" {
 region = "ap-southeast-1"
 access_key = "my-access-key"
 secret_key = "my-secret-key"

}

resource "aws_instance" "ec2-terra" {
    ami = "ami-0df7a207adb9748c7"
    instance_type = var.instty
}

output "pub_ip" {
    value = aws_instance.ec2-terra.public_ip
}