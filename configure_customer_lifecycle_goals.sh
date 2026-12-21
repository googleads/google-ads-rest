#!/bin/bash
# Copyright 2026 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# Configures account-level customer lifecycle goals using GoalService and
# attaches campaign-level configurations using CampaignGoalConfigService.
#
# Variables:
#   API_VERSION,
#   CUSTOMER_ID,
#   MANAGER_CUSTOMER_ID,
#   OAUTH2_ACCESS_TOKEN:
#     See https://developers.google.com/google-ads/api/rest/auth#request_headers
#     for details.
#   CAMPAIGN_RESOURCE_NAME: Resource name of an existing Campaign.
#   NCA_GOAL_RESOURCE_NAME: Resource name of an existing NCA Goal.
#   RETENTION_GOAL_RESOURCE_NAME: Resource name of an existing Retention Goal.
#   LOYALTY_GOAL_RESOURCE_NAME: Resource name of an existing Loyalty Goal.

# [START create_nca_goal]
# Creates an account-level New Customer Acquisition (NCA) goal.
# Do not set goalType; it is output-only and inferred from
# newCustomerAcquisitionGoalSettings.
curl -f --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/Goals:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<EOF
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
curl -f --request POST \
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
curl -f --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/Goals:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<EOF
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
curl -f --request POST \
  "https://googleads.googleapis.com/v${API_VERSION}/customers/${CUSTOMER_ID}/Goals:mutate" \
  --header "Content-Type: application/json" \
  --header "login-customer-id: ${MANAGER_CUSTOMER_ID}" \
  --header "Authorization: Bearer ${OAUTH2_ACCESS_TOKEN}" \
  --data @- <<EOF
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
curl -f --request POST \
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
# To bid only for existing or lapsed customers, set targetOption to
# "TARGET_SPECIFIC" instead.
curl -f --request POST \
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
curl -f --request POST \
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
