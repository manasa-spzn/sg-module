#create a security group for the ALB
resource "aws_security_group" "alb_sg" {
  region      = var.region
  description = "Security group for ALB"
  name        = "alb_sg"
  vpc_id      = var.id_vpc
}

#allow all ssh and http traffic to the ALB security group
resource "aws_vpc_security_group_ingress_rule" "alb_inbound_http" {
  region            = var.region
  security_group_id = aws_security_group.alb_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}


#allow all outbound traffic from the ALB security group
resource "aws_vpc_security_group_egress_rule" "alb_outbound" {
  region            = var.region
  security_group_id = aws_security_group.alb_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

#create a security group for the EC2 instances
resource "aws_security_group" "ec2_sg" {
  region      = var.region
  description = "Security group for EC2 instances"
  name        = "ec2_sg"
  vpc_id      = var.id_vpc
}

#allow inbound and outbound traffic only from the ALB security group
resource "aws_vpc_security_group_ingress_rule" "ec2_inbound_from_alb" {
  region                       = var.region
  security_group_id            = aws_security_group.ec2_sg.id
  referenced_security_group_id = aws_security_group.alb_sg.id
  ip_protocol                  = -1
}
resource "aws_vpc_security_group_egress_rule" "ec2_outbound" {
  region            = var.region
  security_group_id = aws_security_group.ec2_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = -1
}
