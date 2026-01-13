variable "create" {
  description = "Whether to create the KMS key"
  type        = bool
  default     = true
}

variable "description" {
  description = "Description of the KMS key"
  type        = string
  default     = "KMS key"
}

variable "deletion_window_in_days" {
  description = "Duration in days after which the key is deleted after destruction of the resource"
  type        = number
  default     = 30
}

variable "enable_key_rotation" {
  description = "Specifies whether key rotation is enabled"
  type        = bool
  default     = false
}

variable "key_usage" {
  description = "Specifies the intended use of the key. Valid values: ENCRYPT_DECRYPT, SIGN_VERIFY, or GENERATE_VERIFY_MAC"
  type        = string
  default     = "ENCRYPT_DECRYPT"
  validation {
    condition     = contains(["ENCRYPT_DECRYPT", "SIGN_VERIFY", "GENERATE_VERIFY_MAC"], var.key_usage)
    error_message = "key_usage must be one of: ENCRYPT_DECRYPT, SIGN_VERIFY, or GENERATE_VERIFY_MAC."
  }
}

variable "customer_master_key_spec" {
  description = "Specifies whether the key contains a symmetric key or an asymmetric key pair and the encryption algorithms or signing algorithms that the key supports. Valid values: SYMMETRIC_DEFAULT, RSA_2048, RSA_3072, RSA_4096, ECC_NIST_P256, ECC_NIST_P384, ECC_NIST_P521, or ECC_SECG_P256K1"
  type        = string
  default     = "SYMMETRIC_DEFAULT"
}

variable "key_owners" {
  description = "List of ARNs that should have full access to the key (key owners)"
  type        = list(string)
  default     = []
}

variable "key_administrators" {
  description = "List of ARNs that should have administrative access to the key"
  type        = list(string)
  default     = []
}

variable "key_users" {
  description = "List of ARNs that should have usage access to the key"
  type        = list(string)
  default     = []
}

variable "aliases" {
  description = "List of aliases to create for the KMS key"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Map of tags to assign to the KMS key"
  type        = map(string)
  default     = {}
}

