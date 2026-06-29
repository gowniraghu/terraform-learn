terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.39.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}



resource "aws_instance" "my_ec2_instance" { 
  ami           = "ami-0da76fc3b821b1152"
  instance_type = "t2.micro"
  
    # Customise root volume
  root_block_device {
    volume_type = "gp3"
    volume_size = 15

    
  }

  # Add extra volumes if needed 
  dynamic "ebs_block_device" {
    for_each = [
      {
        device_name = "/dev/sda2"
        volume_type = "gp3"
        volume_size = 20
      }
    ]
    content {
      device_name = ebs_block_device.value.device_name
      volume_type = ebs_block_device.value.volume_type
      volume_size = ebs_block_device.value.volume_size
      encrypted   = true
    }
  }

  tags = {
    Name = "MyEC2Instance"
  }
}





 


## aws sts get-caller-identity : to know about the current user and AWS account details
## AMI 