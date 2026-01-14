# Security Group
module "security_group" {
  source = "../security-group"
  count  = local.create_security_group ? 1 : 0

  name        = local.security_group_name
  description = var.security_group_description
  vpc_id      = var.vpc_id

  ingress_rules = lookup(var.security_group_rules, "ingress_rules", [])
  ingress_rules_with_cidr = lookup(var.security_group_rules, "ingress_rules_with_cidr", [])
  ingress_rules_with_source_security_group_id = lookup(var.security_group_rules, "ingress_rules_with_source_security_group_id", [])
  egress_rules = lookup(var.security_group_rules, "egress_rules", ["all-all"])
  egress_rules_with_cidr = lookup(var.security_group_rules, "egress_rules_with_cidr", [])

  tags = var.tags
}

# IAM Role for Instance Profile
module "iam_role" {
  source = "../iam-role"
  count  = local.create_iam_instance_profile ? 1 : 0

  name = local.iam_role_name

  assume_role_policy_statements = local.assume_role_policy_statements
  managed_policy_arns          = var.managed_policy_arns
  inline_policy_statements     = var.inline_policy_statements

  tags = var.tags
}

# IAM Instance Profile
resource "aws_iam_instance_profile" "this" {
  count = local.create_iam_instance_profile ? 1 : 0

  name = "${local.iam_role_name}-profile"
  role = module.iam_role[0].role_name

  tags = var.tags
}

# EC2 Instance
resource "aws_instance" "this" {
  count = local.create_count

  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name
  monitoring    = var.monitoring

  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = local.create_security_group ? [module.security_group[0].security_group_id] : var.vpc_security_group_ids
  associate_public_ip_address = var.associate_public_ip_address

  iam_instance_profile = local.create_iam_instance_profile ? aws_iam_instance_profile.this[0].name : var.iam_instance_profile

  user_data            = var.user_data
  user_data_base64     = var.user_data_base64

  disable_api_termination         = var.disable_api_termination
  instance_initiated_shutdown_behavior = var.instance_initiated_shutdown_behavior

  placement_group = var.placement_group
  tenancy         = var.tenancy
  host_id         = var.host_id

  cpu_core_count       = var.cpu_core_count
  cpu_threads_per_core = var.cpu_threads_per_core

  dynamic "root_block_device" {
    for_each = length(var.root_block_device) > 0 ? var.root_block_device : []
    content {
      volume_type           = lookup(root_block_device.value, "volume_type", "gp3")
      volume_size           = lookup(root_block_device.value, "volume_size", 8)
      iops                  = lookup(root_block_device.value, "iops", null)
      throughput            = lookup(root_block_device.value, "throughput", null)
      encrypted             = lookup(root_block_device.value, "encrypted", true)
      kms_key_id            = lookup(root_block_device.value, "kms_key_id", null)
      delete_on_termination = lookup(root_block_device.value, "delete_on_termination", true)
    }
  }

  dynamic "ebs_block_device" {
    for_each = var.ebs_block_device
    content {
      device_name           = ebs_block_device.value.device_name
      volume_type           = lookup(ebs_block_device.value, "volume_type", "gp3")
      volume_size           = ebs_block_device.value.volume_size
      iops                  = lookup(ebs_block_device.value, "iops", null)
      throughput            = lookup(ebs_block_device.value, "throughput", null)
      encrypted             = lookup(ebs_block_device.value, "encrypted", true)
      kms_key_id            = lookup(ebs_block_device.value, "kms_key_id", null)
      delete_on_termination = lookup(ebs_block_device.value, "delete_on_termination", true)
      snapshot_id           = lookup(ebs_block_device.value, "snapshot_id", null)
    }
  }

  dynamic "metadata_options" {
    for_each = var.metadata_options != null ? [var.metadata_options] : []
    content {
      http_endpoint               = lookup(metadata_options.value, "http_endpoint", "enabled")
      http_put_response_hop_limit = lookup(metadata_options.value, "http_put_response_hop_limit", 1)
      http_tokens                 = lookup(metadata_options.value, "http_tokens", "optional")
      instance_metadata_tags     = lookup(metadata_options.value, "instance_metadata_tags", "disabled")
    }
  }

  enclave_options {
    enabled = var.enclave_options_enabled
  }

  tags = merge(
    var.tags,
    {
      Name = var.name
    }
  )

  volume_tags = var.volume_tags

  lifecycle {
    ignore_changes = var.ignore_ami_changes ? [ami] : []
  }
}
