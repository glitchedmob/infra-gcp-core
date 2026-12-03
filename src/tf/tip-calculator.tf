locals {
  tip_calculator_project_id     = "tip-calculator-fa44f"
  tip_calculator_application_id = "com.levizitting.tipcalculator"

  # These registration IDs are from the app's Android and iOS Firebase configs.
  tip_calculator_android_app_id = "1:47095307496:android:7bdb4dc0e6c6aaa74b7d5d"
  tip_calculator_ios_app_id     = "1:47095307496:ios:2e0fb986d6b487e84b7d5d"
}

resource "google_project" "tip_calculator" {
  project_id = local.tip_calculator_project_id
  name       = var.tip_calculator_project_display_name

  lifecycle {
    prevent_destroy = true
    # Preserve existing billing, labels, and parent until they are inventoried.
    ignore_changes = [billing_account, folder_id, labels, org_id]
  }
}

resource "google_firebase_project" "tip_calculator" {
  provider = google-beta
  project  = google_project.tip_calculator.project_id

  lifecycle {
    prevent_destroy = true
  }
}

resource "google_firebase_android_app" "tip_calculator" {
  provider     = google-beta
  project      = google_firebase_project.tip_calculator.project
  package_name = local.tip_calculator_application_id
  display_name = var.tip_calculator_android_display_name

  lifecycle {
    prevent_destroy = true
    # Preserve all registered signing certificates during adoption.
    ignore_changes = [sha1_hashes, sha256_hashes]
  }
}

resource "google_firebase_apple_app" "tip_calculator" {
  provider     = google-beta
  project      = google_firebase_project.tip_calculator.project
  bundle_id    = local.tip_calculator_application_id
  display_name = var.tip_calculator_ios_display_name

  lifecycle {
    prevent_destroy = true
    # Preserve the existing App Store metadata during adoption.
    ignore_changes = [app_store_id, team_id]
  }
}

resource "google_project_service" "tip_calculator" {
  for_each = var.tip_calculator_existing_services

  project            = google_project.tip_calculator.project_id
  service            = each.value
  disable_on_destroy = false
}
