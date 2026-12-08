variable "name" {
  description = "Permission set name (max 32 chars)."
  type        = string
}

variable "description" {
  type    = string
  default = null
}

variable "session_duration" {
  description = "ISO-8601 duration, e.g. PT8H (max PT12H)."
  type        = string
  default     = "PT1H"
}

variable "inline_policy" {
  description = "Inline policy JSON, or null."
  type        = string
  default     = null
}

variable "customer_managed_policies" {
  description = "Customer-managed policy references; each policy must exist in every assigned account."
  type = list(object({
    name = string
    path = optional(string, "/")
  }))
  default = []
}

variable "managed_policy_arns" {
  type    = list(string)
  default = []
}

variable "tags" {
  type    = map(string)
  default = {}
}
