# EC2 Instance Module

This module manages AWS EC2 instances with support for security groups, IAM roles, EBS volumes, and various instance configurations.

## Features

- Create EC2 instances
- Security group management (reusing security-group module)
- IAM instance profile creation (reusing iam-role module)
- Root and EBS block device configuration
- Metadata options configuration
- Nitro Enclaves support
- User data support
- Monitoring configuration

## Usage

### Basic Example

```hcl
module "ec2_instance" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/ec2?ref=ec2/v1.0.0"

  name         = "my-instance"
  ami          = "ami-12345678"
  instance_type = "t3.medium"
  key_name     = "my-key-pair"
  subnet_id    = module.vpc.private_subnet_ids[0]

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 50
      encrypted   = true
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### EC2 with Security Group

```hcl
module "ec2_instance" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/ec2?ref=ec2/v1.0.0"

  name         = "my-instance"
  ami          = "ami-12345678"
  instance_type = "t3.medium"
  subnet_id    = module.vpc.private_subnet_ids[0]
  vpc_id       = module.vpc.vpc_id

  create_security_group = true
  security_group_rules = {
    ingress_rules = ["ssh-tcp", "http-80-tcp"]
    egress_rules  = ["all-all"]
  }

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 50
      encrypted   = true
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### EC2 with IAM Instance Profile

```hcl
module "ec2_instance" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/ec2?ref=ec2/v1.0.0"

  name         = "my-instance"
  ami          = "ami-12345678"
  instance_type = "t3.medium"
  subnet_id    = module.vpc.private_subnet_ids[0]

  create_iam_instance_profile = true
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  ]

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 50
      encrypted   = true
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### EC2 with Multiple EBS Volumes

```hcl
module "ec2_instance" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/ec2?ref=ec2/v1.0.0"

  name         = "my-instance"
  ami          = "ami-12345678"
  instance_type = "t3.medium"
  subnet_id    = module.vpc.private_subnet_ids[0]

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 80
      encrypted   = true
    }
  ]

  ebs_block_device = [
    {
      device_name = "/dev/xvdb"
      volume_type = "gp3"
      volume_size = 200
      encrypted   = true
    },
    {
      device_name = "/dev/xvdc"
      volume_type = "gp3"
      volume_size = 200
      encrypted   = true
    }
  ]

  volume_tags = {
    Backup = "true"
  }

  tags = {
    Environment = "production"
  }
}
```

### EC2 with Metadata Options

```hcl
module "ec2_instance" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/ec2?ref=ec2/v1.0.0"

  name         = "my-instance"
  ami          = "ami-12345678"
  instance_type = "t3.medium"
  subnet_id    = module.vpc.private_subnet_ids[0]

  metadata_options = {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "enabled"
  }

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 50
      encrypted   = true
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### EC2 with User Data

```hcl
module "ec2_instance" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/ec2?ref=ec2/v1.0.0"

  name         = "my-instance"
  ami          = "ami-12345678"
  instance_type = "t3.medium"
  subnet_id    = module.vpc.private_subnet_ids[0]

  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
  EOF

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 50
      encrypted   = true
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### EC2 with Public IP

```hcl
module "ec2_instance" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/ec2?ref=ec2/v1.0.0"

  name                        = "my-instance"
  ami                         = "ami-12345678"
  instance_type               = "t3.medium"
  subnet_id                   = module.vpc.public_subnet_ids[0]
  associate_public_ip_address = true

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 50
      encrypted   = true
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.7.5 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |

## Resources

| Name | Type |
|------|------|
| [aws_instance.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |
| [aws_iam_instance_profile.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_instance_profile) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create EC2 instance | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the EC2 instance | `string` | n/a | yes |
| <a name="input_ami"></a> [ami](#input\_ami) | AMI ID to use for the instance | `string` | n/a | yes |
| <a name="input_instance_type"></a> [instance_type](#input\_instance_type) | Instance type | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet_id](#input\_subnet_id) | Subnet ID to launch the instance in | `string` | n/a | yes |
| <a name="input_key_name"></a> [key_name](#input\_key_name) | Key pair name for SSH access | `string` | `null` | no |
| <a name="input_monitoring"></a> [monitoring](#input\_monitoring) | Whether to enable detailed monitoring | `bool` | `false` | no |
| <a name="input_root_block_device"></a> [root_block_device](#input\_root_block_device) | Root block device configuration | `list(object)` | `[]` | no |
| <a name="input_ebs_block_device"></a> [ebs_block_device](#input\_ebs_block_device) | EBS block device configurations | `list(object)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the instance | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_instance_id"></a> [instance_id](#output\_instance_id) | EC2 instance ID |
| <a name="output_instance_arn"></a> [instance_arn](#output\_instance_arn) | EC2 instance ARN |
| <a name="output_instance_public_ip"></a> [instance_public_ip](#output\_instance_public_ip) | Public IP address of the instance |
| <a name="output_instance_private_ip"></a> [instance_private_ip](#output\_instance_private_ip) | Private IP address of the instance |
| <a name="output_security_group_id"></a> [security_group_id](#output\_security_group_id) | Security group ID (if created) |
| <a name="output_iam_instance_profile_name"></a> [iam_instance_profile_name](#output\_iam_instance_profile_name) | IAM instance profile name (if created) |
