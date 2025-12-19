variable "policies" {
  type = map(object({
    display_name = string
    policy_id    = string
  }))
}
