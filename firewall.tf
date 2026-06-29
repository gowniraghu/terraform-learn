/*
resource "aws_security_group" "allow_tls" {
  name        = "terraform-secyurity-group"
  description = "Allow TLS inbound traffic and all outbound traffic"
  tags = {
    Name = "terraform-security-group"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
*/
resource "aws_security_group" "my-security" {
  name        = "my-security-group"
  description = "Allow TLS inbound traffic and all outbound traffic"
  tags = {
    Name = "my-security-group"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  }


  /*
  resource "aws_security_group" "bastion_ec2_public" {
  name   = "bastion-public-${var.env}-${var.instance}"
  vpc_id = module.vpc.vpc.id

  ingress {
    cidr_blocks = [
      module.cidr.cidr_blocks[var.instance]["vpn"][var.env],
      module.cidr.cidr_blocks[var.instance]["office"][var.env]
    ]
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    description = "SSH access from VPN and Office IPs over internet"
  }

  egress {
    cidr_blocks = [module.cidr.cidr_blocks[var.instance]["ogs"][var.env]]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    description = "Access to machines in OGS ${var.env} VPC"
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    description = "Internet access for yum install and system manager"
  }

  tags = {
    Name = "bastion-public-${var.env}-${var.instance}"
  }
}
  */
