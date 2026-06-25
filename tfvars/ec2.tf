resource "aws_instance" "terraform" {
  ami           = "ami-0220d79f3f480ecf5"
  instance_type = "${var.instance_type}"
  vpc_security_group_ids = [aws_security_group.allow_all.id]
  tags = merge(
    local.common_tags, 
    {
      Name = "${local.common_name}-tfvars-multiple-environment"
    }
  )
}

resource "aws_security_group" "allow_all" {
  name   = "${local.common_name}-tfvars-multiple-environment"
 
  egress {
    from_port        = var.egress_from_port # from port 0 to to port 0 means all ports
    to_port          = var.egress_to_port 
    protocol         = var.protocol # -1 means all protocols
    cidr_blocks      = var.cidr # internet 
  }

  ingress {
    from_port        = var.ingress_from_port
    to_port          = var.ingress_to_port
    protocol         = var.protocol
    cidr_blocks      = var.cidr
  }

 tags = merge(
    local.common_tags, 
    {
      Name = "${local.common_name}-tfvars-multiple-environment"
    }
  )  
}  
