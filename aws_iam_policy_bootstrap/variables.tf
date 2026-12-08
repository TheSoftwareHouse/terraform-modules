variable "name" {
  type = string
}

variable "path" {
  type    = string
  default = "/"
}

variable "description" {
  type    = string
  default = null
}

variable "policy" {
  description = "Initial policy document. Changes after creation are ignored."
  type        = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
