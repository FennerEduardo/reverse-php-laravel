# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ApiToken
Feature: ApiToken
  Operations found in the code: DELETE /api-tokens/{userId}/{tokenId}, GET /api-tokens/{userId}/{tokenId}, PUT /api-tokens/{userId}/{tokenId}, GET /api-tokens/{userId}/{tokenId}/delete, GET /api-tokens/{userId}/create, POST /api-tokens/{userId}/create.

  # evidence: ev-c6059a548c routes/web.php:294
  @command:DeleteApiToken @confidence:strong
  Scenario: Delete the api token
    # evidence: ev-7d8e8187d8 routes/web.php:294
    Given a signed-in user
    # evidence: ev-c6059a548c routes/web.php:294
    And an existing api token
    # evidence: ev-c6059a548c routes/web.php:294
    When the user deletes the api token
    # evidence: ev-760f884ec6 routes/web.php:294
    Then the api token is deleted

  # evidence: ev-c6059a548c routes/web.php:294
  @command:DeleteApiToken @confidence:strong
  Scenario: An unauthenticated user cannot delete the api token
    # evidence: ev-7d8e8187d8 routes/web.php:294
    Given a user who is not signed in
    # evidence: ev-c6059a548c routes/web.php:294
    When the user deletes the api token
    # evidence: ev-7d8e8187d8 routes/web.php:294
    Then the request is denied as unauthorized

  # evidence: ev-0ad22b3874 routes/web.php:291
  @query:ShowEditApiTokenForm @confidence:strong
  Scenario: Show the edit api token form
    # evidence: ev-61ccf5fb11 routes/web.php:291
    Given a signed-in user
    # evidence: ev-0ad22b3874 routes/web.php:291
    And an existing edit api token form
    # evidence: ev-0ad22b3874 routes/web.php:291
    When the user shows the edit api token form
    # evidence: ev-64745a2671 routes/web.php:291
    Then the edit api token form is returned

  # evidence: ev-0ad22b3874 routes/web.php:291
  @query:ShowEditApiTokenForm @confidence:strong
  Scenario: An unauthenticated user cannot show the edit api token form
    # evidence: ev-61ccf5fb11 routes/web.php:291
    Given a user who is not signed in
    # evidence: ev-0ad22b3874 routes/web.php:291
    When the user shows the edit api token form
    # evidence: ev-61ccf5fb11 routes/web.php:291
    Then the request is denied as unauthorized

  # evidence: ev-fe3ba5694b routes/web.php:292
  @command:UpdateApiToken @confidence:strong
  Scenario: Update the api token
    # evidence: ev-3e35cd6fe2 routes/web.php:292
    Given a signed-in user
    # evidence: ev-fe3ba5694b routes/web.php:292
    And an existing api token
    # evidence: ev-fe3ba5694b routes/web.php:292
    When the user updates the api token
    # evidence: ev-7594b4da3b routes/web.php:292
    Then the api token is updated

  # evidence: ev-fe3ba5694b routes/web.php:292
  @command:UpdateApiToken @confidence:strong
  Scenario: An unauthenticated user cannot update the api token
    # evidence: ev-3e35cd6fe2 routes/web.php:292
    Given a user who is not signed in
    # evidence: ev-fe3ba5694b routes/web.php:292
    When the user updates the api token
    # evidence: ev-3e35cd6fe2 routes/web.php:292
    Then the request is denied as unauthorized

  # evidence: ev-285e9b2ff0 routes/web.php:293
  @query:ShowDeleteApiTokenForm @confidence:strong
  Scenario: Show the delete api token form
    # evidence: ev-d32164b212 routes/web.php:293
    Given a signed-in user
    # evidence: ev-285e9b2ff0 routes/web.php:293
    And an existing delete api token form
    # evidence: ev-285e9b2ff0 routes/web.php:293
    When the user shows the delete api token form
    # evidence: ev-682e2746cc routes/web.php:293
    Then the delete api token form is returned

  # evidence: ev-285e9b2ff0 routes/web.php:293
  @query:ShowDeleteApiTokenForm @confidence:strong
  Scenario: An unauthenticated user cannot show the delete api token form
    # evidence: ev-d32164b212 routes/web.php:293
    Given a user who is not signed in
    # evidence: ev-285e9b2ff0 routes/web.php:293
    When the user shows the delete api token form
    # evidence: ev-d32164b212 routes/web.php:293
    Then the request is denied as unauthorized

  # evidence: ev-0ab8ec0b33 routes/web.php:289
  @query:ShowCreateApiTokenForm @confidence:strong
  Scenario: Show the create api token form
    # evidence: ev-f34246e0d8 routes/web.php:289
    Given a signed-in user
    # evidence: ev-0ab8ec0b33 routes/web.php:289
    And an existing create api token form
    # evidence: ev-0ab8ec0b33 routes/web.php:289
    When the user shows the create api token form
    # evidence: ev-ac9163ce34 routes/web.php:289
    Then the create api token form is returned

  # evidence: ev-0ab8ec0b33 routes/web.php:289
  @query:ShowCreateApiTokenForm @confidence:strong
  Scenario: An unauthenticated user cannot show the create api token form
    # evidence: ev-f34246e0d8 routes/web.php:289
    Given a user who is not signed in
    # evidence: ev-0ab8ec0b33 routes/web.php:289
    When the user shows the create api token form
    # evidence: ev-f34246e0d8 routes/web.php:289
    Then the request is denied as unauthorized

  # evidence: ev-996b641774 routes/web.php:290
  @command:CreateApiToken @confidence:strong
  Scenario: Create the api token
    # evidence: ev-8bbe607393 routes/web.php:290
    Given a signed-in user
    # evidence: ev-996b641774 routes/web.php:290
    When the user creates the api token
    # evidence: ev-9eb8720587 routes/web.php:290
    Then the api token is created

  # evidence: ev-996b641774 routes/web.php:290
  @command:CreateApiToken @confidence:strong
  Scenario: An unauthenticated user cannot create the api token
    # evidence: ev-8bbe607393 routes/web.php:290
    Given a user who is not signed in
    # evidence: ev-996b641774 routes/web.php:290
    When the user creates the api token
    # evidence: ev-8bbe607393 routes/web.php:290
    Then the request is denied as unauthorized
