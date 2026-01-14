# GuardDuty Module

This module manages AWS GuardDuty detectors with support for data sources and features.

## Features

- Create GuardDuty detectors
- Configure data sources (S3, Kubernetes, Malware Protection)
- Enable GuardDuty features (EKS Runtime Monitoring, etc.)
- Finding publishing frequency configuration

## Usage

### Basic Example

```hcl
module "guardduty" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/guardduty?ref=guardduty/v1.0.0"

  enable = true

  tags = {
    Environment = "production"
  }
}
```

### GuardDuty with Kubernetes Audit Logs

```hcl
module "guardduty" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/guardduty?ref=guardduty/v1.0.0"

  enable = true

  datasources = {
    kubernetes = {
      audit_logs = {
        enable = true
      }
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### GuardDuty with EKS Runtime Monitoring

```hcl
module "guardduty" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/guardduty?ref=guardduty/v1.0.0"

  enable = true

  datasources = {
    kubernetes = {
      audit_logs = {
        enable = true
      }
    }
  }

  features = [
    {
      name   = "EKS_RUNTIME_MONITORING"
      status = "ENABLED"
      additional_configuration = [
        {
          name   = "EKS_ADDON_MANAGEMENT"
          status = "ENABLED"
        }
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### GuardDuty with All Data Sources

```hcl
module "guardduty" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/guardduty?ref=guardduty/v1.0.0"

  enable = true
  finding_publishing_frequency = "FIFTEEN_MINUTES"

  datasources = {
    s3_logs = {
      enable = true
    }
    kubernetes = {
      audit_logs = {
        enable = true
      }
    }
    malware_protection = {
      scan_ec2_instance_with_findings = {
        ebs_volumes = {
          enable = true
        }
      }
    }
  }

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
| [aws_guardduty_detector.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/guardduty_detector) | resource |
| [aws_guardduty_detector_feature.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/guardduty_detector_feature) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create GuardDuty resources | `bool` | `true` | no |
| <a name="input_enable"></a> [enable](#input\_enable) | Whether to enable GuardDuty detector | `bool` | `true` | no |
| <a name="input_finding_publishing_frequency"></a> [finding_publishing_frequency](#input\_finding_publishing_frequency) | Frequency of notifications for finding occurrences | `string` | `"SIX_HOURS"` | no |
| <a name="input_datasources"></a> [datasources](#input\_datasources) | Data sources configuration | `object` | `{}` | no |
| <a name="input_features"></a> [features](#input\_features) | List of GuardDuty features to enable | `list(object)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_detector_id"></a> [detector_id](#output\_detector_id) | GuardDuty detector ID |
| <a name="output_detector_arn"></a> [detector_arn](#output\_detector_arn) | GuardDuty detector ARN |
| <a name="output_detector_account_id"></a> [detector_account_id](#output\_detector_account_id) | GuardDuty detector account ID |
