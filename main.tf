resource "aws_instance" "main"{
    ami = local.ami_id # users cannot override
    instance_type = var.instance_type
    vpc_security_group_ids = var.sg_ids #[aws_security_group.allow_terraform.id] #list
    tags = merge( var.ec2_tags,
      local.common_tags,{
        Name = "${var.project}-${var.environment}-${var.component}"

      }
    )
}

#uses default VPC
resource "aws_security_group" "allow_terraform" {
  name        = "allow_terraform"
  description = "Allow TLS inbound traffic and all outbound traffic"
  
 # outbound trafic
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1" #all traffic
    cidr_blocks      = ["0.0.0.0/0"]
  }

   tags ={
      Name = "terraform-demo"
      project = "Roboshop"
      Environment = "Dev"
    }
}