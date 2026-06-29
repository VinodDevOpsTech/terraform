resource "aws_instance" "Terraform-Demo-1" {
    ami = var.ami_id
    instance_type = var.instance-type
    vpc_security_group_ids =  [aws_security_group.roboshop.id]

    tags = merge(
        var.common-tags,

        {
            name = "terraform-demo"
            environment = "dev"
        }
    )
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
    
        tags = merge(
        var.common-tags,

        {
            name = "aws_security_group"
            environment = "dev"
        }
    )
    }