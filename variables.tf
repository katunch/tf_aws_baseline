variable "route53_hosted_zone_id" {
  type        = string
  description = "The ID of the hosted zone to create the record in"
}

variable "hosted_zone_name" {
  type        = string
  description = "FQDN for the hosted zone"
}

variable "create_us_east_1_certificate" {
  type        = bool
  default     = true
  nullable    = false
  description = "Whether to create and validate the ACM certificate in us-east-1"
}

variable "lb_access_logs_enabled" {
  type        = bool
  default     = false
  nullable    = false
  description = "Whether the load balancer writes access logs to `lb_logs_bucket`"
}

variable "lb_connection_logs_enabled" {
  type        = bool
  default     = false
  nullable    = false
  description = "Whether the load balancer writes connection logs to `lb_logs_bucket`"
}

variable "lb_logs_bucket" {
  type        = string
  default     = null
  description = "Name of an existing S3 bucket that receives the load balancer access and connection logs. Required if one of the log types is enabled"
}

variable "lb_access_logs_prefix" {
  type        = string
  default     = "access"
  description = "S3 key prefix for the load balancer access logs"
}

variable "lb_connection_logs_prefix" {
  type        = string
  default     = "connection"
  description = "S3 key prefix for the load balancer connection logs"
}
