provider "google" {
  add_terraform_attribution_label = false
  deletion_policy                 = "PREVENT"
}

provider "google-beta" {
  add_terraform_attribution_label = false
  deletion_policy                 = "PREVENT"
  user_project_override           = true
}
