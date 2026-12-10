variable "audience" {
  description = "Who will use it, in one sentence"
  type        = string
}
variable "job" {
  description = "The one thing version one must do end to end"
  type        = string
}
variable "done" {
  description = "Two to five checks you can do yourself"
  type        = list(string)
  validation {
    condition     = length(var.done) >= 2 && length(var.done) <= 5
    error_message = "Give two to five 'done when' checks you can do yourself."
  }
}
variable "out_of_scope" {
  description = "What to leave for later"
  type        = list(string)
  default     = []
}
variable "stack" {
  description = "Limits on the tech"
  type        = string
  default     = ""
}
variable "report" {
  description = "How the agent should tell you what changed"
  type        = string
}
variable "path" {
  description = "Where to write the brief"
  type        = string
  default     = "BRIEF.md"
}
