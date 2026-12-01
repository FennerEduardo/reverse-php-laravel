# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Setting
Feature: Setting
  Operations found in the code: GET /settings, GET /settings/{category}, POST /settings/{category}.

  # evidence: ev-81de5f1e5b routes/web.php:322
  @query:ListSettings @confidence:strong
  Scenario: List the settings
    # evidence: ev-00644297d1 routes/web.php:322
    Given a signed-in user
    # evidence: ev-81de5f1e5b routes/web.php:322
    When the user lists the settings
    # evidence: ev-5fa13e9ab2 routes/web.php:322
    Then the settings are returned

  # evidence: ev-81de5f1e5b routes/web.php:322
  @query:ListSettings @confidence:strong
  Scenario: An unauthenticated user cannot list the settings
    # evidence: ev-00644297d1 routes/web.php:322
    Given a user who is not signed in
    # evidence: ev-81de5f1e5b routes/web.php:322
    When the user lists the settings
    # evidence: ev-00644297d1 routes/web.php:322
    Then the request is denied as unauthorized

  # evidence: ev-9b7d3f9c54 routes/web.php:323
  @query:GetSetting @confidence:strong
  Scenario: Retrieve the setting
    # evidence: ev-a556c4f184 routes/web.php:323
    Given a signed-in user
    # evidence: ev-9b7d3f9c54 routes/web.php:323
    And an existing setting
    # evidence: ev-9b7d3f9c54 routes/web.php:323
    When the user retrieves the setting
    # evidence: ev-3247bd1370 routes/web.php:323
    Then the setting is returned

  # evidence: ev-9b7d3f9c54 routes/web.php:323
  @query:GetSetting @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the setting
    # evidence: ev-a556c4f184 routes/web.php:323
    Given a user who is not signed in
    # evidence: ev-9b7d3f9c54 routes/web.php:323
    When the user retrieves the setting
    # evidence: ev-a556c4f184 routes/web.php:323
    Then the request is denied as unauthorized

  # evidence: ev-5e8b007a2f routes/web.php:324
  @command:CreateSetting @confidence:strong
  Scenario: Create the setting
    # evidence: ev-c4cf3bb755 routes/web.php:324
    Given a signed-in user
    # evidence: ev-5e8b007a2f routes/web.php:324
    When the user creates the setting
    # evidence: ev-d3403ec756 routes/web.php:324
    Then the setting is created

  # evidence: ev-5e8b007a2f routes/web.php:324
  @command:CreateSetting @confidence:strong
  Scenario: An unauthenticated user cannot create the setting
    # evidence: ev-c4cf3bb755 routes/web.php:324
    Given a user who is not signed in
    # evidence: ev-5e8b007a2f routes/web.php:324
    When the user creates the setting
    # evidence: ev-c4cf3bb755 routes/web.php:324
    Then the request is denied as unauthorized
