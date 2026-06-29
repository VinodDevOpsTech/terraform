resource "aws_instance" "Terraform-Demo-1" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = "t3.micro"
    vpc_security_group_ids =  [aws_security_group.roboshop.id]

    tags = {
        Name = "Terraform-Demo"
    
    }
}

resource "aws_security_group" "roboshop" {
    # ... other configuration ...
    name = "allow terraform"
    description = "Allow TLS inbound traffic and all outbound traffic"

    tags = { 
        Name = "allow terraform"
    }

    egress {
        from_port        = 0
        to_port          = 0
        protocol         = "-1"
        cidr_blocks      = ["0.0.0.0/0"]
        ipv6_cidr_blocks = ["::/0"]
    }
    }