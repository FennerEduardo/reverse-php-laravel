# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Webhook
Feature: Webhook
  Operations found in the code: GET /settings/webhooks, DELETE /settings/webhooks/{id}, GET /settings/webhooks/{id}, PUT /settings/webhooks/{id}, GET /settings/webhooks/{id}/delete, GET /settings/webhooks/create, POST /settings/webhooks/create.
  References: WebhookTrackedEvent.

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
    And an existing webhook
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
    # evidence: ev-5949a57f1d routes/web.php:310, ev-6561e0b2b9 app/Activity/Controllers/WebhookController.php:97
    When the user updates the webhook with
      | field    | rules                             |
      | name     | required, max 150                 |
      | endpoint | required, url, max 500            |
      | events   | required, array                   |
      | active   | required                          |
      | timeout  | required, integer, min 1, max 600 |
    # evidence: ev-146c5eb65f routes/web.php:310
    Then the webhook is updated

  # evidence: ev-5949a57f1d routes/web.php:310
  @command:UpdateWebhook @confidence:strong
  Scenario Outline: Updating the webhook is rejected when a field is invalid
    # evidence: ev-cd9054b307 routes/web.php:310
    Given a signed-in user
    # evidence: ev-5949a57f1d routes/web.php:310
    When the user updates the webhook
    # evidence: ev-2134761b5e app/Activity/Controllers/WebhookController.php:104, ev-37e6def0ce app/Activity/Controllers/WebhookController.php:100, ev-3a5b6e6673 app/Activity/Controllers/WebhookController.php:101, ev-487842a7e9 app/Activity/Controllers/WebhookController.php:102, ev-62c2691b46 app/Activity/Controllers/WebhookController.php:101, ev-6e32ab29ab app/Activity/Controllers/WebhookController.php:104, ev-7f66a3af40 app/Activity/Controllers/WebhookController.php:104, ev-aed9028201 app/Activity/Controllers/WebhookController.php:102, ev-b600ebde49 app/Activity/Controllers/WebhookController.php:101, ev-c71709a796 app/Activity/Controllers/WebhookController.php:100, ev-cfedd03c95 app/Activity/Controllers/WebhookController.php:103, ev-f2edbeb248 app/Activity/Controllers/WebhookController.php:104
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                        |
      # evidence: ev-cfedd03c95 app/Activity/Controllers/WebhookController.php:103
      | active   | missing                        |
      # evidence: ev-b600ebde49 app/Activity/Controllers/WebhookController.php:101
      | endpoint | missing                        |
      # evidence: ev-62c2691b46 app/Activity/Controllers/WebhookController.php:101
      | endpoint | not small enough (at most 500) |
      # evidence: ev-3a5b6e6673 app/Activity/Controllers/WebhookController.php:101
      | endpoint | not valid                      |
      # evidence: ev-487842a7e9 app/Activity/Controllers/WebhookController.php:102
      | events   | missing                        |
      # evidence: ev-aed9028201 app/Activity/Controllers/WebhookController.php:102
      | events   | not a list                     |
      # evidence: ev-c71709a796 app/Activity/Controllers/WebhookController.php:100
      | name     | missing                        |
      # evidence: ev-37e6def0ce app/Activity/Controllers/WebhookController.php:100
      | name     | not small enough (at most 150) |
      # evidence: ev-2134761b5e app/Activity/Controllers/WebhookController.php:104
      | timeout  | missing                        |
      # evidence: ev-6e32ab29ab app/Activity/Controllers/WebhookController.php:104
      | timeout  | not a whole number             |
      # evidence: ev-7f66a3af40 app/Activity/Controllers/WebhookController.php:104
      | timeout  | not large enough (at least 1)  |
      # evidence: ev-f2edbeb248 app/Activity/Controllers/WebhookController.php:104
      | timeout  | not small enough (at most 600) |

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
  @command:DeleteWebhookDelete @confidence:strong
  Scenario: Delete the webhook delete
    # evidence: ev-3864963727 routes/web.php:311
    Given a signed-in user
    # evidence: ev-dec499c495 routes/web.php:311
    And an existing webhook delete
    # evidence: ev-dec499c495 routes/web.php:311
    When the user deletes the webhook delete
    # evidence: ev-9bb80ad517 routes/web.php:311
    Then the webhook delete is deleted

  # evidence: ev-dec499c495 routes/web.php:311
  @command:DeleteWebhookDelete @confidence:strong
  Scenario: An unauthenticated user cannot delete the webhook delete
    # evidence: ev-3864963727 routes/web.php:311
    Given a user who is not signed in
    # evidence: ev-dec499c495 routes/web.php:311
    When the user deletes the webhook delete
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
    # evidence: ev-a4790689c6 routes/web.php:308, ev-f12c35ab78 app/Activity/Controllers/WebhookController.php:59
    When the user creates a webhook with
      | field    | rules                             |
      | name     | required, max 150                 |
      | endpoint | required, url, max 500            |
      | events   | required, array                   |
      | active   | required                          |
      | timeout  | required, integer, min 1, max 600 |
    # evidence: ev-f9dc75a900 routes/web.php:308
    Then the webhook is created

  # evidence: ev-a4790689c6 routes/web.php:308
  @command:CreateWebhook @confidence:strong
  Scenario Outline: Creating a webhook is rejected when a field is invalid
    # evidence: ev-f9d9d9f6be routes/web.php:308
    Given a signed-in user
    # evidence: ev-a4790689c6 routes/web.php:308
    When the user creates a webhook
    # evidence: ev-25c53a8e5f app/Activity/Controllers/WebhookController.php:62, ev-34336ec0d5 app/Activity/Controllers/WebhookController.php:63, ev-6345a4570f app/Activity/Controllers/WebhookController.php:65, ev-659262b011 app/Activity/Controllers/WebhookController.php:63, ev-7ec73cfe23 app/Activity/Controllers/WebhookController.php:62, ev-87ed65d850 app/Activity/Controllers/WebhookController.php:64, ev-88b016e063 app/Activity/Controllers/WebhookController.php:66, ev-9535235404 app/Activity/Controllers/WebhookController.php:66, ev-a8b68bb73a app/Activity/Controllers/WebhookController.php:66, ev-cedf11ae67 app/Activity/Controllers/WebhookController.php:64, ev-d325aee73e app/Activity/Controllers/WebhookController.php:66, ev-f8e4a1b177 app/Activity/Controllers/WebhookController.php:63
    Then the request is rejected because the <field> is <problem>

    Examples:
      | field    | problem                        |
      # evidence: ev-6345a4570f app/Activity/Controllers/WebhookController.php:65
      | active   | missing                        |
      # evidence: ev-34336ec0d5 app/Activity/Controllers/WebhookController.php:63
      | endpoint | missing                        |
      # evidence: ev-f8e4a1b177 app/Activity/Controllers/WebhookController.php:63
      | endpoint | not small enough (at most 500) |
      # evidence: ev-659262b011 app/Activity/Controllers/WebhookController.php:63
      | endpoint | not valid                      |
      # evidence: ev-cedf11ae67 app/Activity/Controllers/WebhookController.php:64
      | events   | missing                        |
      # evidence: ev-87ed65d850 app/Activity/Controllers/WebhookController.php:64
      | events   | not a list                     |
      # evidence: ev-25c53a8e5f app/Activity/Controllers/WebhookController.php:62
      | name     | missing                        |
      # evidence: ev-7ec73cfe23 app/Activity/Controllers/WebhookController.php:62
      | name     | not small enough (at most 150) |
      # evidence: ev-a8b68bb73a app/Activity/Controllers/WebhookController.php:66
      | timeout  | missing                        |
      # evidence: ev-88b016e063 app/Activity/Controllers/WebhookController.php:66
      | timeout  | not a whole number             |
      # evidence: ev-9535235404 app/Activity/Controllers/WebhookController.php:66
      | timeout  | not large enough (at least 1)  |
      # evidence: ev-d325aee73e app/Activity/Controllers/WebhookController.php:66
      | timeout  | not small enough (at most 600) |

  # evidence: ev-a4790689c6 routes/web.php:308
  @command:CreateWebhook @confidence:strong
  Scenario: An unauthenticated user cannot create a webhook
    # evidence: ev-f9d9d9f6be routes/web.php:308
    Given a user who is not signed in
    # evidence: ev-a4790689c6 routes/web.php:308
    When the user creates a webhook
    # evidence: ev-f9d9d9f6be routes/web.php:308
    Then the request is denied as unauthorized
