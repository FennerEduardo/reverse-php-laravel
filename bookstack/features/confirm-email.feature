# Proposed by `ghk reverse` (beta) from the source code.
# Characterization: it describes what the system does today, not what it should do.
# Review every scenario, then run `ghk reverse accept` to move it into the specifications.
@reverse-engineered @characterization @needs-review
@aggregate:ConfirmEmail
Feature: ConfirmEmail
  Operations found in the code: GET /register/confirm, GET /register/confirm/{token}, POST /register/confirm/accept, GET /register/confirm/awaiting, POST /register/confirm/resend.

  # evidence: ev-772f7d65f3 routes/web.php:353
  @query:ListConfirmEmails @confidence:inferred
  Scenario: List the confirm emails
    # evidence: ev-772f7d65f3 routes/web.php:353
    When the user lists the confirm emails
    # evidence: ev-43d4ff72e6 routes/web.php:353
    Then the confirm emails are returned

  # evidence: ev-1a2c6d4600 routes/web.php:356
  @query:GetAcceptForm @confidence:inferred
  Scenario: Retrieve the accept form
    # evidence: ev-1a2c6d4600 routes/web.php:356
    Given an existing accept form
    # evidence: ev-1a2c6d4600 routes/web.php:356
    When the user retrieves the accept form
    # evidence: ev-bfdccb8651 routes/web.php:356
    Then the accept form is returned

  # evidence: ev-633ac8c217 routes/web.php:357
  @command:ConfirmConfirmEmail @confidence:inferred
  Scenario: Confirm a confirm email
    # evidence: ev-633ac8c217 routes/web.php:357
    When the user confirms a confirm email
    # evidence: ev-781a157ac3 routes/web.php:357
    Then the confirm email is confirmed

  # evidence: ev-74a0bef404 routes/web.php:354
  @query:GetAwaiting @confidence:inferred
  Scenario: Retrieve the awaiting
    # evidence: ev-74a0bef404 routes/web.php:354
    When the user retrieves the awaiting
    # evidence: ev-f6e64bdbe1 routes/web.php:354
    Then the awaiting is returned

  # evidence: ev-3507c16b31 routes/web.php:355
  @command:CreateConfirmEmail @confidence:inferred
  Scenario: Create a confirm email
    # evidence: ev-3507c16b31 routes/web.php:355
    When the user creates a confirm email
    # evidence: ev-6e17eb4145 routes/web.php:355
    Then the confirm email is created
