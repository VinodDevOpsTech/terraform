resource "aws_instance" "roboshop" {
    count = length(var.instances) # count loop 
    ami = var.ami_id
    instance_type = var.instance-type
    vpc_security_group_ids =  [aws_security_group.roboshop[count.index].id,
                                aws_security_group.common.id] # sg's of common and with instance name

    tags ={
        Name = "${var.instances[count.index]}-server" # instance name = roboshop-dev-"instance"
    }
}

resource "aws_security_group" "roboshop" {
    # ... other configuration ...
    count = length(var.instances)
    name = "${var.instances[count.index]}" 
    description = "Allow TLS inbound traffic and all outbound traffic"

    
    egress {
        from_port        = var.port
        to_port          = var.port
        protocol         = "-1"
        cidr_blocks      = var.ip
    }
    
        tags ={
            Name = "${var.instances[count.index]}" 
        }


        lifecycle {
                create_before_destroy = true
                    }
}
    


resource "aws_security_group" "common" {

    # ... other configuration ...
    name = "${var.project}-common" # roboshop-dev-common
    description = "Allow TLS inbound traffic and all outbound traffic"

    
    egress {
        from_port        = var.port
        to_port          = var.port
        protocol         = "-1"
        cidr_blocks      = var.ip
    }
    
        tags ={

            Name = "${var.project}-common"  # roboshop-dev-common
        }

        lifecycle {
                create_before_destroy = true
                    }

    }    