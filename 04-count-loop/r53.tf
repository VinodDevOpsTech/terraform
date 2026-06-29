resource "aws_route53_record" "roboshop" {
    count = length(var.instances)
    zone_id = var.zone
    name    = "${var.instances[count.index]}-${var.environment}.${var.domain-name}"
    type    = "A"
    ttl     = 1
    records = [aws_instance.roboshop[count.index].private_ip]
}  

resource "aws_route53_record" "frontend" {
    count = contains(var.instances, "frontend")? 1 : 0
    zone_id = var.zone
    name    = "www.${var.domain-name}"
    type    = "A"
    ttl     = 1
    records = [aws_instance.roboshop[index(var.instances, "frontend")].public_ip]
}    