# Terraform aws instance

## Resource 
*EC2 Instance

## Input
* project(Required) - user should pass their project name (string)
* Environment (Required) - user should pass their Environment of their infra (string)
* Component (Required) - - user should pass Component they are creating for  (string)
* Instance_type(Optional) - User should pass the instance they need. Default is t3.micro
* sg_ids (Required)- user should pass the security group ids, they wanted to associate with the instance (list)
* Ec2_tags (Optional) - User can add extra tags that can be added to the instance (map)


## Output
* public_ip - Public IP of the instance created
* private_ip - Private IP of the instance created# terraform-aws-instance
