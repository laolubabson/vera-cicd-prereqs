variable name {
  type        = string
  default     = ""
  description = "resource name"
}

variable tags {
  type = map(string)

  default = {
    Name            = ""
    Env             = ""
    Project         = ""
    Owner           = ""   
    Repository      = ""
    Script          = ""
  }
}