import {
  to = google_project.tip_calculator
  id = local.tip_calculator_project_id
}

import {
  to = google_firebase_project.tip_calculator
  id = "projects/${local.tip_calculator_project_id}"
}

import {
  to = google_firebase_android_app.tip_calculator
  id = "projects/${local.tip_calculator_project_id}/androidApps/${local.tip_calculator_android_app_id}"
}

import {
  to = google_firebase_apple_app.tip_calculator
  id = "projects/${local.tip_calculator_project_id}/iosApps/${local.tip_calculator_ios_app_id}"
}

import {
  for_each = var.tip_calculator_existing_services

  to = google_project_service.tip_calculator[each.key]
  id = "${local.tip_calculator_project_id}/${each.key}"
}
