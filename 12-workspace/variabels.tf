variable "project" {
    default = "project"
}
variable "instance-type" {
    type = map
    default = {
        dev =  "t3.micro"
        prod = "t3.small"
    }
}