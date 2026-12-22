# Copyright 2026 Google LLC

# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at

#     https://www.apache.org/licenses/LICENSE-2.0

# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Configures account-level customer lifecycle goals using GoalService and
# attaches campaign-level configurations using CampaignGoalConfigService.
#
# Run each curl command individually rather than executing this file
# end-to-end: each lifecycle goal type is unique per account (and GoalService
# does not support removing goals), and later commands require resource names
# returned by earlier requests.
#
# Note: If your account uses cross-account conversion tracking, configure
# account-level Goal resources in the conversion manager account while keeping
# CampaignGoalConfig resources in the client advertising account.

# [START create_nca_goal]
# Creates an account-level New Customer Acquisition (NCA) goal.
# Do not set goalType; it is output-only and inferred from
# newCustomerAcquisitionGoalSettings.
# High lifetime value (additionalHighLifetimeValue) must be greater than
# additionalValue.
#
# Variables:
#   API_VERSION: Numeric API version >= 25 (for example, 26; omit leading "v").
#   CUSTOMER_ID: The Google Ads customer ID (without hyphens).
#   MANAGER_CUSTOMER_ID: Optional manager customer ID (leave unset/empty for
#     direct client account access).
#   OAUTH2_ACCESS_TOKEN:
#     See https://developers.google.com/google-ads/api/rest/auth#request-headers
#     for details.
curl --compressed --fail-with-body --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/Goals:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<'EOF'
{
  "operations": [
    {
      "create": {
        "newCustomerAcquisitionGoalSettings": {
          "valueSettings": {
            "additionalValue": 50.0,
            "additionalHighLifetimeValue": 100.0
          }
        }
      }
    }
  ]
}
EOF
# [END create_nca_goal]

# [START update_nca_goal]
# Updates value settings on an existing New Customer Acquisition goal.
# High lifetime value (additionalHighLifetimeValue) must be greater than
# additionalValue.
#
# Variables:
#   API_VERSION: Numeric API version >= 25 (for example, 26; omit leading "v").
#   CUSTOMER_ID: The Google Ads customer ID (without hyphens).
#   MANAGER_CUSTOMER_ID: Optional manager customer ID (leave unset/empty for
#     direct client account access).
#   OAUTH2_ACCESS_TOKEN:
#     See https://developers.google.com/google-ads/api/rest/auth#request-headers
#     for details.
#   NCA_GOAL_RESOURCE_NAME: Resource name of the NCA Goal
#     (customers/{customer_id}/goals/{goal_id}) as returned by the previous
#     step.
curl --compressed --fail-with-body --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/Goals:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<EOF
{
  "operations": [
    {
      "update": {
        "resourceName": "${NCA_GOAL_RESOURCE_NAME}",
        "newCustomerAcquisitionGoalSettings": {
          "valueSettings": {
            "additionalValue": 55.0,
            "additionalHighLifetimeValue": 110.0
          }
        }
      },
      "updateMask": "newCustomerAcquisitionGoalSettings.valueSettings.additionalValue,newCustomerAcquisitionGoalSettings.valueSettings.additionalHighLifetimeValue"
    }
  ]
}
EOF
# [END update_nca_goal]

# [START create_retention_goal]
# Creates an account-level Customer Retention goal.
# Do not set goalType; it is output-only and inferred from
# retentionGoalSettings.
# High lifetime value (additionalHighLifetimeValue) must be greater than
# additionalValue. Requires Customer Match user list eligibility.
#
# Variables:
#   API_VERSION: Numeric API version >= 25 (for example, 26; omit leading "v").
#   CUSTOMER_ID: The Google Ads customer ID (without hyphens).
#   MANAGER_CUSTOMER_ID: Optional manager customer ID (leave unset/empty for
#     direct client account access).
#   OAUTH2_ACCESS_TOKEN:
#     See https://developers.google.com/google-ads/api/rest/auth#request-headers
#     for details.
curl --compressed --fail-with-body --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/Goals:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<'EOF'
{
  "operations": [
    {
      "create": {
        "retentionGoalSettings": {
          "valueSettings": {
            "additionalValue": 50.0,
            "additionalHighLifetimeValue": 100.0
          }
        }
      }
    }
  ]
}
EOF
# [END create_retention_goal]

# [START create_loyalty_retention_goal]
# Creates an account-level Loyalty Retention goal.
# Do not set goalType; it is output-only and inferred from
# loyaltyRetentionGoalSettings.
#
# Variables:
#   API_VERSION: Numeric API version >= 25 (for example, 26; omit leading "v").
#   CUSTOMER_ID: The Google Ads customer ID (without hyphens).
#   MANAGER_CUSTOMER_ID: Optional manager customer ID (leave unset/empty for
#     direct client account access).
#   OAUTH2_ACCESS_TOKEN:
#     See https://developers.google.com/google-ads/api/rest/auth#request-headers
#     for details.
curl --compressed --fail-with-body --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/Goals:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<'EOF'
{
  "operations": [
    {
      "create": {
        "loyaltyRetentionGoalSettings": {
          "valueSettings": {
            "valueMultiplier": 1.5
          }
        }
      }
    }
  ]
}
EOF
# [END create_loyalty_retention_goal]

# [START create_campaign_nca_config]
# Creates a CampaignGoalConfig for New Customer Acquisition (NCA).
# Sets only additionalValue on valueSettingsOverride so this configuration
# works across all eligible campaign types.
#
# Variables:
#   API_VERSION: Numeric API version >= 25 (for example, 26; omit leading "v").
#   CUSTOMER_ID: The Google Ads customer ID (without hyphens).
#   MANAGER_CUSTOMER_ID: Optional manager customer ID (leave unset/empty for
#     direct client account access).
#   OAUTH2_ACCESS_TOKEN:
#     See https://developers.google.com/google-ads/api/rest/auth#request-headers
#     for details.
#   CAMPAIGN_RESOURCE_NAME: Resource name of an existing Campaign
#     (customers/{customer_id}/campaigns/{campaign_id}).
#   NCA_GOAL_RESOURCE_NAME: Resource name of the NCA Goal
#     (customers/{customer_id}/goals/{goal_id}) as returned when creating the
#     account-level NCA Goal in the earlier step.
curl --compressed --fail-with-body --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/CampaignGoalConfigs:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<EOF
{
  "operations": [
    {
      "create": {
        "campaign": "${CAMPAIGN_RESOURCE_NAME}",
        "goal": "${NCA_GOAL_RESOURCE_NAME}",
        "campaignNewCustomerAcquisitionSettings": {
          "targetOption": "TARGET_ALL",
          "valueSettingsOverride": {
            "additionalValue": 60.0
          }
        }
      }
    }
  ]
}
EOF
# [END create_campaign_nca_config]

# [START create_campaign_retention_config]
# Creates a CampaignGoalConfig for Customer Retention.
# Defaults to "TARGET_ALL". Setting "TARGET_SPECIFIC" (retention-only mode)
# requires allowlist access, disallows valueSettingsOverride, and cannot be
# combined with NCA or Loyalty Retention value configs on the same campaign.
#
# Variables:
#   API_VERSION: Numeric API version >= 25 (for example, 26; omit leading "v").
#   CUSTOMER_ID: The Google Ads customer ID (without hyphens).
#   MANAGER_CUSTOMER_ID: Optional manager customer ID (leave unset/empty for
#     direct client account access).
#   OAUTH2_ACCESS_TOKEN:
#     See https://developers.google.com/google-ads/api/rest/auth#request-headers
#     for details.
#   CAMPAIGN_RESOURCE_NAME: Resource name of an existing supported Campaign
#     (customers/{customer_id}/campaigns/{campaign_id}).
#   RETENTION_GOAL_RESOURCE_NAME: Resource name of the Customer Retention
#     Goal (customers/{customer_id}/goals/{goal_id}) as returned when
#     creating the account-level Customer Retention Goal in the earlier step.
curl --compressed --fail-with-body --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/CampaignGoalConfigs:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<EOF
{
  "operations": [
    {
      "create": {
        "campaign": "${CAMPAIGN_RESOURCE_NAME}",
        "goal": "${RETENTION_GOAL_RESOURCE_NAME}",
        "campaignRetentionSettings": {
          "targetOption": "TARGET_ALL"
        }
      }
    }
  ]
}
EOF
# [END create_campaign_retention_config]

# [START create_campaign_loyalty_retention_config]
# Creates a CampaignGoalConfig for Loyalty Retention.
# Note: showTargetedLoyaltyMemberBenefitsInPla is supported for Performance Max
# and Shopping campaigns, not Search campaigns.
#
# Variables:
#   API_VERSION: Numeric API version >= 25 (for example, 26; omit leading "v").
#   CUSTOMER_ID: The Google Ads customer ID (without hyphens).
#   MANAGER_CUSTOMER_ID: Optional manager customer ID (leave unset/empty for
#     direct client account access).
#   OAUTH2_ACCESS_TOKEN:
#     See https://developers.google.com/google-ads/api/rest/auth#request-headers
#     for details.
#   CAMPAIGN_RESOURCE_NAME: Resource name of an existing Performance Max or
#     Shopping Campaign (customers/{customer_id}/campaigns/{campaign_id}).
#   LOYALTY_GOAL_RESOURCE_NAME: Resource name of the Loyalty Retention Goal
#     (customers/{customer_id}/goals/{goal_id}) as returned when creating the
#     account-level Loyalty Retention Goal in the earlier step.
curl --compressed --fail-with-body --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/CampaignGoalConfigs:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<EOF
{
  "operations": [
    {
      "create": {
        "campaign": "${CAMPAIGN_RESOURCE_NAME}",
        "goal": "${LOYALTY_GOAL_RESOURCE_NAME}",
        "campaignLoyaltyRetentionSettings": {
          "enableBidAdjustmentsForLoyaltyMembers": true,
          "showTargetedLoyaltyMemberBenefitsInPla": true
        }
      }
    }
  ]
}
EOF
# [END create_campaign_loyalty_retention_config]
