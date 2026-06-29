locals{
    name = "${var.project}-${var.environment}"
    instance_type = var.instance_type
    ami_id = data.aws_ami.DevOps.id

    common_tags = {
        name = "${var.project}-${var.environment}"
        Environment = var.environment
        Project = var.project
    }
    ec2_tags = merge(
        local.common_tags,
        {
            name = "${local.name}-locals-demo"
        }
    )

    sg_tags = merge(
        local.common_tags,
        {
            name = "${local.name}-common"
        }
    )
    
}