# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:UserInvite
Feature: UserInvite
  Operations found in the code: GET /register/invite/{token}, POST /register/invite/{token}.

  # evidence: ev-9bee4467cd routes/web.php:378
  @query:GetSetPassword @confidence:inferred
  Scenario: Retrieve the set password
    # evidence: ev-9bee4467cd routes/web.php:378
    Given an existing set password
    # evidence: ev-9bee4467cd routes/web.php:378
    When the user retrieves the set password
    # evidence: ev-ab7269a80b routes/web.php:378
    Then the set password is returned

  # evidence: ev-6e1a2923ec routes/web.php:379
  @command:SetPassword @confidence:inferred
  Scenario: Set the password
    # evidence: ev-6e1a2923ec routes/web.php:379
    Given an existing password
    # evidence: ev-6e1a2923ec routes/web.php:379, ev-94e92b7449 app/Access/Controllers/UserInviteController.php:57
    When the user sets the password with
      | field    | rules    |
      | password | required |
    # evidence: ev-0c6482746b routes/web.php:379
    Then the password is set

  # evidence: ev-6e1a2923ec routes/web.php:379
  @command:SetPassword @confidence:strong
  Scenario: Setting the password is rejected when password is missing
    # evidence: ev-6e1a2923ec routes/web.php:379
    When the user sets the password
    # evidence: ev-21dc94a492 app/Access/Controllers/UserInviteController.php:60
    Then the request is rejected because the password is missing
