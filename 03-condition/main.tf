resource "aws_instance" "Terraform-Demo-1" {
    ami = var.ami_id
    instance_type = var.environment == "dev" ? "t3.micro" : "t3.small"
    vpc_security_group_ids =  [aws_security_group.roboshop.id]

    tags = var.ec2_tags
}

resource "aws_security_group" "roboshop" {
    # ... other configuration ...
    name = var.sg_name
    description = "Allow TLS inbound traffic and all outbound traffic"

    
    egress {
        from_port        = var.port
        to_port          = var.port
        protocol         = "-1"
        cidr_blocks      = var.ip
    }
    
        tags =var.sg_tags
    }