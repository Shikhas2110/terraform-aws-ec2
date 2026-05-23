provider "aws" {
  region = "us-east-1"
}

module "ec2_instance" {
  source = "../../modules/ec2"

  instance_name      = "my-app-server"
  ami_id             = "ami-0c02fb55956c7d316" # Amazon Linux 2 (us-east-1)
  instance_type      = "t3.micro"
  subnet_id          = "subnet-xxxxxxxx"
  security_group_ids = ["sg-xxxxxxxx"]

  root_volume_size = 30
  root_volume_type = "gp3"

  associate_eip              = false
  enable_detailed_monitoring = false

  environment = "dev"
  tags = {
    Project = "Demo"
    Owner   = "benori-team"
  }
}

output "instance_id" {
  value = module.ec2_instance.instance_id
}

output "private_ip" {
  value = module.ec2_instance.private_ip
}
