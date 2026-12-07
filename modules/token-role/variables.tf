variable "roles" {
  description = "Token roles by name: the policies a token created from the role may carry, its renewal period in seconds, and the addresses it works from."
  type = map(object({
    policies    = list(string)
    period      = optional(number, 86400)
    bound_cidrs = list(string)
  }))
}
