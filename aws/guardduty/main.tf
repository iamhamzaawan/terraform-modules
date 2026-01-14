# GuardDuty Detector
resource "aws_guardduty_detector" "this" {
  count = local.create_count

  enable                       = var.enable
  finding_publishing_frequency = var.finding_publishing_frequency

  dynamic "datasources" {
    for_each = [var.datasources]
    content {
      dynamic "s3_logs" {
        for_each = lookup(datasources.value, "s3_logs", null) != null ? [datasources.value.s3_logs] : []
        content {
          enable = s3_logs.value.enable
        }
      }

      dynamic "kubernetes" {
        for_each = lookup(datasources.value, "kubernetes", null) != null ? [datasources.value.kubernetes] : []
        content {
          dynamic "audit_logs" {
            for_each = [kubernetes.value.audit_logs]
            content {
              enable = audit_logs.value.enable
            }
          }
        }
      }

      dynamic "malware_protection" {
        for_each = lookup(datasources.value, "malware_protection", null) != null ? [datasources.value.malware_protection] : []
        content {
          dynamic "scan_ec2_instance_with_findings" {
            for_each = [malware_protection.value.scan_ec2_instance_with_findings]
            content {
              dynamic "ebs_volumes" {
                for_each = [scan_ec2_instance_with_findings.value.ebs_volumes]
                content {
                  enable = ebs_volumes.value.enable
                }
              }
            }
          }
        }
      }
    }
  }

  tags = var.tags
}

# GuardDuty Detector Features
resource "aws_guardduty_detector_feature" "this" {
  for_each = local.create_count > 0 ? {
    for feature in var.features : feature.name => feature
  } : {}

  detector_id = aws_guardduty_detector.this[0].id
  name        = each.value.name
  status      = each.value.status

  dynamic "additional_configuration" {
    for_each = length(lookup(each.value, "additional_configuration", [])) > 0 ? each.value.additional_configuration : []
    content {
      name   = additional_configuration.value.name
      status = additional_configuration.value.status
    }
  }
}
