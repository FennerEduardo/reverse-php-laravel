# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:Shortcut
Feature: Shortcut
  Operations found in the code: GET /my-account/shortcuts, PUT /my-account/shortcuts.

  # evidence: ev-350fd61a69 routes/web.php:265
  @query:GetShortcuts @confidence:strong
  Scenario: Retrieve the shortcuts
    # evidence: ev-3c1b4afc10 routes/web.php:265
    Given a signed-in user
    # evidence: ev-350fd61a69 routes/web.php:265
    When the user retrieves the shortcuts
    # evidence: ev-18601bdaaf routes/web.php:265
    Then the shortcuts is returned

  # evidence: ev-350fd61a69 routes/web.php:265
  @query:GetShortcuts @confidence:strong
  Scenario: An unauthenticated user cannot retrieve the shortcuts
    # evidence: ev-3c1b4afc10 routes/web.php:265
    Given a user who is not signed in
    # evidence: ev-350fd61a69 routes/web.php:265
    When the user retrieves the shortcuts
    # evidence: ev-3c1b4afc10 routes/web.php:265
    Then the request is denied as unauthorized

  # evidence: ev-89aad3268e routes/web.php:266
  @command:UpdateShortcuts @confidence:strong
  Scenario: Update a shortcuts
    # evidence: ev-e6a19d543e routes/web.php:266
    Given a signed-in user
    # evidence: ev-89aad3268e routes/web.php:266
    When the user updates a shortcuts
    # evidence: ev-947f7cdb0c routes/web.php:266
    Then the shortcuts is updated

  # evidence: ev-89aad3268e routes/web.php:266
  @command:UpdateShortcuts @confidence:strong
  Scenario: An unauthenticated user cannot update a shortcuts
    # evidence: ev-e6a19d543e routes/web.php:266
    Given a user who is not signed in
    # evidence: ev-89aad3268e routes/web.php:266
    When the user updates a shortcuts
    # evidence: ev-e6a19d543e routes/web.php:266
    Then the request is denied as unauthorized
