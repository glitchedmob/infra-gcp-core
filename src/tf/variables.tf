variable "tip_calculator_project_display_name" {
  description = "Current GCP display name for the first import. Rename the project in a separate change."
  type        = string
  nullable    = false
}

variable "tip_calculator_android_display_name" {
  description = "Current Firebase display name of the existing Android app."
  type        = string
  nullable    = false
}

variable "tip_calculator_ios_display_name" {
  description = "Current Firebase display name of the existing iOS app."
  type        = string
  nullable    = false
}

variable "tip_calculator_existing_services" {
  description = "Allowlist of services confirmed to be already enabled and ready to import. Never list a service here to enable it."
  type        = set(string)
  default     = []
  nullable    = false
}
