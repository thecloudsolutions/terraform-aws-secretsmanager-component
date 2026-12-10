variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this data source is managed. Defaults to the Region set in the provider configuration."
}

variable "exclude_characters" {
  type        = string
  default     = null
  description = "(Optional) String of the characters that you don't want in the password."
}

variable "exclude_lowercase" {
  type        = bool
  default     = null
  description = "(Optional) Specifies whether to exclude lowercase letters from the password."
}

variable "exclude_numbers" {
  type        = bool
  default     = null
  description = "(Optional) Specifies whether to exclude numbers from the password."
}

variable "exclude_punctuation" {
  type        = bool
  default     = null
  description = "(Optional) Specifies whether to exclude punctuation characters from the password."
}

variable "exclude_uppercase" {
  type        = bool
  default     = null
  description = "(Optional) Specifies whether to exclude uppercase letters from the password."
}

variable "include_space" {
  type        = bool
  default     = null
  description = "(Optional) Specifies whether to include the space character."
}

variable "password_length" {
  type        = number
  default     = null
  description = "(Optional) Length of the password."
}

variable "require_each_included_type" {
  type        = bool
  default     = null
  description = "(Optional) Specifies whether to include at least one upper and lowercase letter, one number, and one punctuation."
}
