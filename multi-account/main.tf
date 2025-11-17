resource "aws_vpc" "deve" {
  provider = aws.deve
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = {
    Name = "roboshop-dev"
  }
}

resource "aws_vpc" "prode" {
  provider = aws.prode
  cidr_block       = "10.1.0.0/16"
  instance_tenancy = "default"
  enable_dns_hostnames = true

  tags = {
    Name = "roboshop-prode"
  }
}

# Requestor Side
resource "aws_vpc_peering_connection" "dev_prode" {
  provider = aws.dev 
  peer_owner_id = var.prod # Owner is always acceptor
  peer_vpc_id   = aws_vpc.prode.id # Acceptor
  vpc_id        = aws_vpc.deve.id
  tags = {
    Name = "roboshop-deve-to-prode"
  }
}

resource "aws_vpc_peering_connection_accepter" "peer" {
  provider                  = aws.prode
  vpc_peering_connection_id = aws_vpc_peering_connection.deve_prode.id  
  auto_accept               = true 

  tags = {
    Name = "roboshop-deve-to-prode"  
  }
}