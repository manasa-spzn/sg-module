output "sg_ec2" {
    description = "Security group for EC2 instances"
    value       = aws_security_group.ec2_sg.id
}

output "sg_alb" {
    description = "Security group for ALB"
    value       = aws_security_group.alb_sg.id
}