output "tip_calculator_project_id" {
  description = "The existing Google Cloud project ID."
  value       = google_project.tip_calculator.project_id
}

output "tip_calculator_project_number" {
  description = "The existing numeric Google Cloud project number."
  value       = google_project.tip_calculator.number
}

output "tip_calculator_firebase_app_ids" {
  description = "The existing Firebase app registration IDs."
  value = {
    android = google_firebase_android_app.tip_calculator.app_id
    ios     = google_firebase_apple_app.tip_calculator.app_id
  }
}
