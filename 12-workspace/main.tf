resource "aws_instance" "terraform-demo" {
    ami = "ami-0220d79f3f480ecf5"
    instance_type = lookup(var.instance-type, local.environment, "not found")
    tags = {
        Name = "${var.project}-${local.environment}-workspace"
        Project = var.project
        Environment = local.environment

    }
}

resource "aws_security_group" "roboshop" {
    name = "${var.project}-${local.environment}-workspace"

    egress {
        from_port        = 0
        to_port          = 0
        protocol         = "-1" # all traffic
        cidr_blocks      = ["0.0.0.0/0"]
    }

    tags = {
        Name = "${var.project}-${local.environment}-workspace"
        Project = var.project
        Environment = local.environment
}
}