locals{
    ami_id = data.aws_ami.DevOps.id
    common_tags ={
        
        project = var.project
        environment = var.environment
        component = var.component
    }
}