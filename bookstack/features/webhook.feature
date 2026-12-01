# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Webhook
Feature: Webhook
  Operations found in the code: GET /settings/webhooks, DELETE /settings/webhooks/{id}, GET /settings/webhooks/{id}, PUT /settings/webhooks/{id}, GET /settings/webhooks/{id}/delete, GET /settings/webhooks/create, POST /settings/webhooks/create.

  # evidence: ev-af136861ec routes/web.php:306
  @query:ListWebhooks @confidence:strong
  Scenario: List the webhooks
    # evidence: ev-4901eac02f routes/web.php:306
    Given a signed-in user
    # evidence: ev-af136861ec routes/web.php:306
    When the user lists the webhooks
    # evidence: ev-a99d937d18 routes/web.php:306
    Then the webhooks are returned

  # evidence: ev-af136861ec routes/web.php:306
  @query:ListWebhooks @confidence:strong
  Scenario: An unauthenticated user cannot list the webhooks
    # evidence: ev-4901eac02f routes/web.php:306
    Given a user who is not signed in
    # evidence: ev-af136861ec routes/web.php:306
    When the user lists the webhooks
    # evidence: ev-4901eac02f routes/web.php:306
    Then the request is denied as unauthorized

  # evidence: ev-ba04588682 routes/web.php:312
  @command:DeleteWebhook @confidence:strong
  Scenario: Delete the webhook
    # evidence: ev-37e50e6f16 routes/web.php:312
    Given a signed-in user
    # evidence: ev-ba04588682 routes/web.php:312
    And an existing webhook
    # evidence: ev-ba04588682 routes/web.php:312
    When the user deletes the webhook
    # evidence: ev-accd4d9888 routes/web.php:312
    Then the webhook is deleted

  # evidence: ev-ba04588682 routes/web.php:312
  @command:DeleteWebhook @confidence:strong
  Scenario: An unauthenticated user cannot delete the webhook
    # evidence: ev-37e50e6f16 routes/web.php:312
    Given a user who is not signed in
    # evidence: ev-ba04588682 routes/web.php:312
    When the user deletes the webhook
    # evidence: ev-37e50e6f16 routes/web.php:312
    Then the request is denied as unauthorized

  # evidence: ev-1f7f1132c6 routes/web.php:309
  @query:ShowEditWebhookForm @confidence:strong
  Scenario: Show the edit webhook form
    # evidence: ev-7c9f8c6445 routes/web.php:309
    Given a signed-in user
    # evidence: ev-1f7f1132c6 routes/web.php:309
    And an existing edit webhook form
    # evidence: ev-1f7f1132c6 routes/web.php:309
    When the user shows the edit webhook form
    # evidence: ev-08efc55d3b routes/web.php:309
    Then the edit webhook form is returned

  # evidence: ev-1f7f1132c6 routes/web.php:309
  @query:ShowEditWebhookForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit webhook form
    # evidence: ev-7c9f8c6445 routes/web.php:309
    Given a user who is not signed in
    # evidence: ev-1f7f1132c6 routes/web.php:309
    When the user shows the edit webhook form
    # evidence: ev-7c9f8c6445 routes/web.php:309
    Then the request is denied as unauthorized

  # evidence: ev-5949a57f1d routes/web.php:310
  @command:UpdateWebhook @confidence:strong
  Scenario: Update the webhook
    # evidence: ev-cd9054b307 routes/web.php:310
    Given a signed-in user
    # evidence: ev-5949a57f1d routes/web.php:310
    And an existing webhook
    # evidence: ev-5949a57f1d routes/web.php:310
    When the user updates the webhook
    # evidence: ev-146c5eb65f routes/web.php:310
    Then the webhook is updated

  # evidence: ev-5949a57f1d routes/web.php:310
  @command:UpdateWebhook @confidence:strong
  Scenario: An unauthenticated user cannot update the webhook
    # evidence: ev-cd9054b307 routes/web.php:310
    Given a user who is not signed in
    # evidence: ev-5949a57f1d routes/web.php:310
    When the user updates the webhook
    # evidence: ev-cd9054b307 routes/web.php:310
    Then the request is denied as unauthorized

  # evidence: ev-dec499c495 routes/web.php:311
  @query:ShowDeleteWebhookForm @confidence:strong
  Scenario: Show the delete webhook form
    # evidence: ev-3864963727 routes/web.php:311
    Given a signed-in user
    # evidence: ev-dec499c495 routes/web.php:311
    And an existing delete webhook form
    # evidence: ev-dec499c495 routes/web.php:311
    When the user shows the delete webhook form
    # evidence: ev-9bb80ad517 routes/web.php:311
    Then the delete webhook form is returned

  # evidence: ev-dec499c495 routes/web.php:311
  @query:ShowDeleteWebhookForm @confidence:strong
  Scenario: An unauthenticated user cannot show the delete webhook form
    # evidence: ev-3864963727 routes/web.php:311
    Given a user who is not signed in
    # evidence: ev-dec499c495 routes/web.php:311
    When the user shows the delete webhook form
    # evidence: ev-3864963727 routes/web.php:311
    Then the request is denied as unauthorized

  # evidence: ev-0db4879fca routes/web.php:307
  @query:ShowCreateWebhookForm @confidence:strong
  Scenario: Show a create webhook form
    # evidence: ev-c2fa6381f1 routes/web.php:307
    Given a signed-in user
    # evidence: ev-0db4879fca routes/web.php:307
    When the user shows a create webhook form
    # evidence: ev-aebe03b3a2 routes/web.php:307
    Then the create webhook form is returned

  # evidence: ev-0db4879fca routes/web.php:307
  @query:ShowCreateWebhookForm @confidence:strong
  Scenario: An unauthenticated user cannot show a create webhook form
    # evidence: ev-c2fa6381f1 routes/web.php:307
    Given a user who is not signed in
    # evidence: ev-0db4879fca routes/web.php:307
    When the user shows a create webhook form
    # evidence: ev-c2fa6381f1 routes/web.php:307
    Then the request is denied as unauthorized

  # evidence: ev-a4790689c6 routes/web.php:308
  @command:CreateWebhook @confidence:strong
  Scenario: Create a webhook
    # evidence: ev-f9d9d9f6be routes/web.php:308
    Given a signed-in user
    # evidence: ev-a4790689c6 routes/web.php:308
    When the user creates a webhook
    # evidence: ev-f9dc75a900 routes/web.php:308
    Then the webhook is created

  # evidence: ev-a4790689c6 routes/web.php:308
  @command:CreateWebhook @confidence:strong
  Scenario: An unauthenticated user cannot create a webhook
    # evidence: ev-f9d9d9f6be routes/web.php:308
    Given a user who is not signed in
    # evidence: ev-a4790689c6 routes/web.php:308
    When the user creates a webhook
    # evidence: ev-f9d9d9f6be routes/web.php:308
    Then the request is denied as unauthorized
