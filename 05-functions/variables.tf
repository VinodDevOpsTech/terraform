variable "common-tags" {
    default = {
        project = "roboshop"
    }
}
variable "zone" {
    type =string
    default = "Z0584760TQ3FQFBERSRB"
}

variable "domain-name"{
    type = string
    default = "maxdevopstech.online"
}


variable "environment" {

    default = "dev"
    type = string
}


variable "ami_id" {
    type   = string
    default = "ami-0220d79f3f480ecf5"
    description = "RHEL DevOps image"

    }

variable "instance-type" {
    type   = string
    default = "t3.micro"
    description = "RHEL instance type"

    validation {
        condition     = contains(["t3.micro", "t3.small"], var.instance-type) 
        error_message = "the instance type is either t3.micro or t3.small type"
    }
}  

variable "ec2_tags" {
    type = map
    default = {
        Name = "Terraform-Demo"
        Project = "roboshop"
        
    
    }
}

variable "project" {
    type = string
    default = "roboshop"
}

variable "sg_name" {
    type = string
    default = "allow terraform"
}

variable "sg_tags" {
    type =  map
    default =  { 
        Name = "allow terraform"
        description = "security group name"

    }
}

variable "port" {
    type = number
    default = 0
}

variable "ip" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "instances" {
    type = list
    default = ["mongodb", "redis", "mysql", "rabbitmq", "catalogue", "cart", "user", "shipping", "payment", "frontend"]
}