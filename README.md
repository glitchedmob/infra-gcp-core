# infra-gcp-core

Manages the existing Tip Calculator Google Cloud project and its Firebase registrations.

## Scope
- Owns: the existing Google Cloud project and its Firebase project, Android app, and iOS app once imported.
- Owns: APIs confirmed to be enabled and explicitly selected for import.
- Does not manage: project billing or placement during adoption, Google Play publishing, or resources that have not been inventoried.

## Structure
- `src/tf/`: The project, Firebase apps, and import blocks for Tip Calculator.
- `.github/workflows/`: The shared OpenTofu validation workflow.

## Run
Copy `.envrc.example` to `.envrc` and edit it before use. The checked-in template matches SGFDEVS and its Google Cloud configuration name is not the one for this repo.

In `.envrc`, set `AWS_DEFAULT_PROFILE` to `levi-personal-admin` and `CLOUDSDK_ACTIVE_CONFIG_NAME` to `lz-admin`. Keep the access-token lines. Replace the two SGFDEVS Terraform variables with the current values from the existing project:

```bash
export TF_VAR_tip_calculator_project_display_name="..."
export TF_VAR_tip_calculator_android_display_name="..."
export TF_VAR_tip_calculator_ios_display_name="..."
# Optional. Include only APIs you have verified are already enabled.
export TF_VAR_tip_calculator_existing_services='[]'
```

Create the gcloud configuration once and log in with the Google account that can access `tip-calculator-fa44f`:

```bash
gcloud config configurations create lz-admin --no-activate
gcloud auth login --configuration=lz-admin
aws sso login --profile levi-personal-admin

make help
make tf-init
```

## Operating constraints
- Uses the LZ S3 and DynamoDB state backend managed by `infra-aws-core`.
- Use the existing display names for adoption. Review the first plan for imports only before applying. Rename the project in a separate change.
- Applies are manual/local. CI runs validation only.
- Use short-lived credentials, not service-account keys.
