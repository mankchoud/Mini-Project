terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

}

locals {
  http_port  = 80
  ssh_port   = 22
  https_port = 443
  all_ips    = "0.0.0.0/0"
}



# mini-project main security group
resource "aws_security_group" "mini-project-sg" {
  name        = var.name
  description = "security group for module"
  vpc_id      = var.vpc_id

  tags = {
    name = var.name
  }


}

#Inbound rule: HTTP(80) port from anywhere
resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.mini-project-sg.id

  cidr_ipv4   = local.all_ips
  from_port   = local.http_port
  to_port     = local.http_port
  ip_protocol = "tcp"



}

#Inbound rule: HTTPS(443) port from anywhere
resource "aws_vpc_security_group_ingress_rule" "allow_https" {

  security_group_id = aws_security_group.mini-project-sg.id

  cidr_ipv4   = local.all_ips
  from_port   = local.https_port
  to_port     = local.https_port
  ip_protocol = "tcp"

}

#Inbound rule : ssh(22) port from my IP only

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {

  security_group_id = aws_security_group.mini-project-sg.id

  cidr_ipv4   = var.ssh_allowed_cidr
  from_port   = local.ssh_port
  to_port     = local.ssh_port
  ip_protocol = "tcp"

}

#Outbound rule : allow all traffic (allow apt and certbot to reach the internet)

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {

  security_group_id = aws_security_group.mini-project-sg.id

  cidr_ipv4   = local.all_ips
  ip_protocol = "-1" #represent all protocols and ports

}
